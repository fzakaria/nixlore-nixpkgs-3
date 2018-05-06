From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mkcast: drop and replace with `xscast`
Date: Sun, 06 May 2018 10:41:47 +0000
Message-ID: <40026.c386870005@nixpkgs.nixlore.dev>
In-Reply-To: <40026@nixpkgs.nixlore.dev>
References: <40026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40026#issuecomment-386870005
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40026&attempt_id=ab7c3fca-96ce-42cb-8b88-90d0fcb5cc7a)

Attempted: xscast

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/qmy2bw57j4l464ni55ibsphacv7k4z43-xscast-unstable-2016-07-26/bin
/nix/store/qmy2bw57j4l464ni55ibsphacv7k4z43-xscast-unstable-2016-07-26/bin/xscast: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qmy2bw57j4l464ni55ibsphacv7k4z43-xscast-unstable-2016-07-26
gzipping man pages under /nix/store/qmy2bw57j4l464ni55ibsphacv7k4z43-xscast-unstable-2016-07-26/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qmy2bw57j4l464ni55ibsphacv7k4z43-xscast-unstable-2016-07-26/bin
patching script interpreter paths in /nix/store/qmy2bw57j4l464ni55ibsphacv7k4z43-xscast-unstable-2016-07-26
checking for references to /build in /nix/store/qmy2bw57j4l464ni55ibsphacv7k4z43-xscast-unstable-2016-07-26...
/nix/store/qmy2bw57j4l464ni55ibsphacv7k4z43-xscast-unstable-2016-07-26
```
