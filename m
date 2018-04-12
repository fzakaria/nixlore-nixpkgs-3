From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introducing NetBSD userland
Date: Thu, 12 Apr 2018 10:00:26 +0000
Message-ID: <38822.c380747755@nixpkgs.nixlore.dev>
In-Reply-To: <38822@nixpkgs.nixlore.dev>
References: <38822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38822#issuecomment-380747755
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38822&attempt_id=600ea1c1-8884-469c-a8b5-8a9d09278181)

Attempted: cvs, musl

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/s262sglk84x36bv7qpf3i12phr4rl7k0-cvs-1.12.13/bin
patching script interpreter paths in /nix/store/s262sglk84x36bv7qpf3i12phr4rl7k0-cvs-1.12.13
/nix/store/s262sglk84x36bv7qpf3i12phr4rl7k0-cvs-1.12.13/share/cvs/contrib/sandbox_status: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/s262sglk84x36bv7qpf3i12phr4rl7k0-cvs-1.12.13/share/cvs/contrib/cvs2vendor: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/s262sglk84x36bv7qpf3i12phr4rl7k0-cvs-1.12.13/share/cvs/contrib/rcs2log: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/s262sglk84x36bv7qpf3i12phr4rl7k0-cvs-1.12.13/share/cvs/contrib/debug_check_log: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/s262sglk84x36bv7qpf3i12phr4rl7k0-cvs-1.12.13/share/cvs/contrib/rcs-to-cvs: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/s262sglk84x36bv7qpf3i12phr4rl7k0-cvs-1.12.13/share/cvs/contrib/newcvsroot: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/s262sglk84x36bv7qpf3i12phr4rl7k0-cvs-1.12.13/bin/cvsbug: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-cvs-1.12.13.drv-0 in /nix/store/s262sglk84x36bv7qpf3i12phr4rl7k0-cvs-1.12.13...
```
