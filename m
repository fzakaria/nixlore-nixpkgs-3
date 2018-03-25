From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] renderdoc: 0.91 -> 1.0
Date: Sun, 25 Mar 2018 12:16:53 +0000
Message-ID: <36761.c375966019@nixpkgs.nixlore.dev>
In-Reply-To: <36761@nixpkgs.nixlore.dev>
References: <36761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36761#issuecomment-375966019
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36761&attempt_id=a80b0e2e-18b9-487a-8a48-9113207b9816)

Attempted: renderdoc

Partial log (click to expand)
```
[ 72%] Built target rdoc_gl
[ 72%] Building CXX object renderdoc/driver/vulkan/CMakeFiles/rdoc_vulkan.dir/wrappers/vk_shader_funcs.cpp.o
[ 72%] Building CXX object renderdoc/driver/vulkan/CMakeFiles/rdoc_vulkan.dir/wrappers/vk_sync_funcs.cpp.o
[ 73%] Building CXX object renderdoc/driver/vulkan/CMakeFiles/rdoc_vulkan.dir/wrappers/vk_wsi_funcs.cpp.o
[ 73%] Building CXX object renderdoc/driver/vulkan/CMakeFiles/rdoc_vulkan.dir/vk_posix.cpp.o
[ 73%] Building CXX object renderdoc/driver/vulkan/CMakeFiles/rdoc_vulkan.dir/vk_linux.cpp.o
[ 73%] Built target rdoc_vulkan
make: *** [Makefile:130: all] Error 2
builder for ‘/nix/store/8jsyqlyiaag9661hqjsai1bw25hlr492-renderdoc-1.0.drv’ failed with exit code 2
error: build of ‘/nix/store/8jsyqlyiaag9661hqjsai1bw25hlr492-renderdoc-1.0.drv’ failed
```
