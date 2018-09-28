From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.LinuxDesktopFiles: init at 0.25
Date: Fri, 28 Sep 2018 14:16:02 +0000
Message-ID: <47480.c425449612@nixpkgs.nixlore.dev>
In-Reply-To: <47480@nixpkgs.nixlore.dev>
References: <47480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47480#issuecomment-425449612
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47480&attempt_id=4446b0e8-884b-482b-b31f-16cfe12a4ef0)

Attempted: perlPackages.LinuxDesktopFiles

Partial log (click to expand)
```
post-installation fixup
Moving /nix/store/kj7g0spb21g6hznk4cp4nsilhayd3bmf-perl5.28.0-Linux-DesktopFiles-0.25/share/man/man3 to /nix/store/cgrj629mgqg7fr2ambim17599k3rp050-perl5.28.0-Linux-DesktopFiles-0.25-devdoc/share/man/man3
Removing empty /nix/store/kj7g0spb21g6hznk4cp4nsilhayd3bmf-perl5.28.0-Linux-DesktopFiles-0.25/share/man/ and (possibly) its parents
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/kj7g0spb21g6hznk4cp4nsilhayd3bmf-perl5.28.0-Linux-DesktopFiles-0.25/lib
patching script interpreter paths in /nix/store/kj7g0spb21g6hznk4cp4nsilhayd3bmf-perl5.28.0-Linux-DesktopFiles-0.25
gzipping man pages under /nix/store/cgrj629mgqg7fr2ambim17599k3rp050-perl5.28.0-Linux-DesktopFiles-0.25-devdoc/share/man/
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/cgrj629mgqg7fr2ambim17599k3rp050-perl5.28.0-Linux-DesktopFiles-0.25-devdoc
/nix/store/kj7g0spb21g6hznk4cp4nsilhayd3bmf-perl5.28.0-Linux-DesktopFiles-0.25
```
