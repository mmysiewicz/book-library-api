package example.com.demo;

import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;

import java.util.Arrays;
import java.util.List;

@Service
public class BookService {

    private final BookRepository bookRepository;

    public BookService(BookRepository bookRepository) {
        this.bookRepository = bookRepository;
    }

    List<Book> getBooks(String sortOption) {

        final String sortOptionForStream = sortOption;

        boolean hasFieldExist = Arrays.stream(Book.class.getDeclaredFields())
                .anyMatch(field -> field.getName().equals(sortOptionForStream));

        if(!hasFieldExist) {
            sortOption = "id";
        }

        return bookRepository.findAll(Sort.by(Sort.Direction.ASC, sortOption));
    }

    public Book saveBook(Book book) {
        return bookRepository.save(book);
    }

    public void deleteBookById(Long id) {
        bookRepository.deleteById(id);
    }

    public Book updateBook(Long id, Book updatedBook) {
        Book book = bookRepository.findById(id).orElse(null);
        if(book == null) {
            throw new RuntimeException("Book not found");
        }
        book.setTitle(updatedBook.getTitle());
        book.setAuthor(updatedBook.getAuthor());
        book.setDescription(updatedBook.getDescription());

        return bookRepository.save(book);
    }
}
