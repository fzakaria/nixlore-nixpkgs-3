From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seafile-client: 6.1.0 -> 6.1.5
Date: Wed, 28 Feb 2018 18:31:25 +0000
Message-ID: <36015.c369336487@nixpkgs.nixlore.dev>
In-Reply-To: <36015@nixpkgs.nixlore.dev>
References: <36015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36015#issuecomment-369336487
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36015&attempt_id=03df079d-2057-447a-b6f5-b2e1d37b4c4f)

Partial log (click to expand)
```
[1996/17378] CXX obj/sandbox/linux/seccomp_bpf/die.o
[1997/17378] CXX obj/sandbox/linux/seccomp_bpf/sandbox_bpf.o
[1998/17378] CXX obj/sandbox/linux/sandbox_services/broker_channel.o
[1999/17378] CXX obj/services/service_manager/public/interfaces/constants_shared_cpp_sources/constants.mojom-shared.o
[2000/17378] CXX obj/services/file/public/interfaces/constants/constants.mojom.o
[2001/17378] CXX obj/ppapi/thunk/thunk/ppb_audio_thunk.o
[2002/17378] CXX obj/device/serial/serial_mojo_shared_cpp_sources/serial.mojom-shared.o
building of '/nix/store/pwq8dpxp76ka2jri87bdhn2hclq3l5q7-qtwebengine-5.10.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/2v7b9nm7q4x66z8zqizcf7fzvb0840pc-seafile-client-6.1.5.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/2v7b9nm7q4x66z8zqizcf7fzvb0840pc-seafile-client-6.1.5.drv' failed
```
