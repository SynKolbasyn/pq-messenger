CLIENT_BUILD_DIR = /workspace/build
CLIENT_TARGET = pq-messenger

.PHONY: client-configure
client-configure:
	cmake -S /workspace/client/ -B $(CLIENT_BUILD_DIR)

.PHONY: client-build
client-build: client-configure
	cmake --build $(CLIENT_BUILD_DIR) --target $(CLIENT_TARGET)

.PHONY: client-run
client-run: client-build
	$(CLIENT_BUILD_DIR)/$(CLIENT_TARGET)

.PHONY: client-clean
client-clean:
	cmake --build $(CLIENT_BUILD_DIR) --target clean
