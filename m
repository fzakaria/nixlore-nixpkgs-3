From: "VlaDexa" <VlaDexa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 1.1.0 -> 1.2.0
Date: Sun, 20 Dec 2026 14:55:54 +0000
Message-ID: <604538.c7888864837@nixpkgs.nixlore.dev>
In-Reply-To: <604538@nixpkgs.nixlore.dev>
References: <604538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604538#issuecomment-7888864837
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 604538 --package llama-cpp-vulkan`
Commit: `076a479d8d92f597a4bd7bd69bac1b3ec77f860f`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- llama-cpp-vulkan

---

llama-cpp-vulkan
<pre>

FAILED: [code=1] shaderc-populate-prefix/src/shaderc-populate-stamp/shaderc-populate-download /build/source/build/vk-shaderc/_deps/shaderc-subbuild/shaderc-populate-prefix/src/shaderc-populate-stamp/shaderc-populate-download
cd /build/source/build/vk-shaderc/_deps &amp;&amp; /nix/store/g19cd27vf7sznmddvsj05gvgjbf0z9ma-cmake-4.5.0/bin/cmake -DCMAKE_MESSAGE_LOG_LEVEL=VERBOSE -P /build/source/build/vk-shaderc/_deps/shaderc-subbuild/shaderc-populate-prefix/src/shaderc-populate-stamp/download-shaderc-populate.cmake &amp;&amp; /nix/store/g19cd27vf7sznmddvsj05gvgjbf0z9ma-cmake-4.5.0/bin/cmake -DCMAKE_MESSAGE_LOG_LEVEL=VERBOSE -P /build/source/build/vk-shaderc/_deps/shaderc-subbuild/shaderc-populate-prefix/src/shaderc-populate-stamp/verify-shaderc-populate.cmake &amp;&amp; /nix/store/g19cd27vf7sznmddvsj05gvgjbf0z9ma-cmake-4.5.0/bin/cmake -DCMAKE_MESSAGE_LOG_LEVEL=VERBOSE -P /build/source/build/vk-shaderc/_deps/shaderc-subbuild/shaderc-populate-prefix/src/shaderc-populate-stamp/extract-shaderc-populate.cmake &amp;&amp; /nix/store/g19cd27vf7sznmddvsj05gvgjbf0z9ma-cmake-4.5.0/bin/cmake -E touch /build/source/build/vk-shaderc/_deps/shaderc-subbuild/shaderc-populate-prefix/src/shaderc-populate-stamp/shaderc-populate-download
ninja: build stopped: subcommand failed.

CMake Error at /nix/store/g19cd27vf7sznmddvsj05gvgjbf0z9ma-cmake-4.5.0/share/cmake-4.5/Modules/FetchContent.cmake:1933 (message):
  Build step for shaderc failed: 1
Call Stack (most recent call first):
  /nix/store/g19cd27vf7sznmddvsj05gvgjbf0z9ma-cmake-4.5.0/share/cmake-4.5/Modules/FetchContent.cmake:1622 (__FetchContent_populateSubbuild)
  /nix/store/g19cd27vf7sznmddvsj05gvgjbf0z9ma-cmake-4.5.0/share/cmake-4.5/Modules/FetchContent.cmake:2160:EVAL:2 (__FetchContent_doPopulation)
  /nix/store/g19cd27vf7sznmddvsj05gvgjbf0z9ma-cmake-4.5.0/share/cmake-4.5/Modules/FetchContent.cmake:2160 (cmake_language)
  /nix/store/g19cd27vf7sznmddvsj05gvgjbf0z9ma-cmake-4.5.0/share/cmake-4.5/Modules/FetchContent.cmake:2401 (__FetchContent_Populate)
  CMakeLists.txt:16 (FetchContent_MakeAvailable)
  CMakeLists.txt:36 (ggml_vk_shaderc_source)

-- Configuring incomplete, errors occurred!
[313/653] Building CXX object vendor/cpp-httplib/CMakeFiles/cpp-httplib.dir/httplib.cpp.o
ninja: build stopped: subcommand failed.</pre>
