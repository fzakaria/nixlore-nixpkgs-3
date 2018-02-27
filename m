From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmng: 2.0.2 -> 2.0.3
Date: Tue, 27 Feb 2018 05:48:27 +0000
Message-ID: <35788.c368755286@nixpkgs.nixlore.dev>
In-Reply-To: <35788@nixpkgs.nixlore.dev>
References: <35788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35788#issuecomment-368755286
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35788&attempt_id=62cdb27b-6a8d-44ff-913e-1ec7c6a758e1)

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/lqhhlrvj0pn16wpz4q5yl7rh3yflnlc1-libmng-2.0.3-dev/lib 
patching script interpreter paths in /nix/store/lqhhlrvj0pn16wpz4q5yl7rh3yflnlc1-libmng-2.0.3-dev
checking for references to /tmp/nix-build-libmng-2.0.3.drv-0 in /nix/store/lqhhlrvj0pn16wpz4q5yl7rh3yflnlc1-libmng-2.0.3-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/6j1z0mj1h7l803bma6ni71bwn6qvfn8a-libmng-2.0.3-devdoc
gzipping man pages under /nix/store/6j1z0mj1h7l803bma6ni71bwn6qvfn8a-libmng-2.0.3-devdoc/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/6j1z0mj1h7l803bma6ni71bwn6qvfn8a-libmng-2.0.3-devdoc
checking for references to /tmp/nix-build-libmng-2.0.3.drv-0 in /nix/store/6j1z0mj1h7l803bma6ni71bwn6qvfn8a-libmng-2.0.3-devdoc...
/nix/store/g7hv6hhrr23j1jcf0z03kz1jk19l8h32-libmng-2.0.3
```
