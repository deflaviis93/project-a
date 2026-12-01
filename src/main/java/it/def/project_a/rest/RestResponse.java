package it.def.project_a.rest;

import java.time.LocalDateTime;

public record RestResponse<T>(T message, LocalDateTime timestamp) {

    public RestResponse(T message) {
        this(message, LocalDateTime.now());
    }
}
