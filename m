From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whois: fix darwin build
Date: Thu, 15 Mar 2018 04:15:36 +0000
Message-ID: <37062.c373255528@nixpkgs.nixlore.dev>
In-Reply-To: <37062@nixpkgs.nixlore.dev>
References: <37062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37062#issuecomment-373255528
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37062&attempt_id=f60aa55a-44fa-44a9-ac62-931f857175b0)

Attempted: whois

Partial log (click to expand)
```
install -m 0644 whois.conf.5 /nix/store/2jp4swchmwbya9nf3f8psqmix5nd72kh-whois-5.3.0/share/man/man5/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2jp4swchmwbya9nf3f8psqmix5nd72kh-whois-5.3.0
shrinking /nix/store/2jp4swchmwbya9nf3f8psqmix5nd72kh-whois-5.3.0/bin/whois
gzipping man pages under /nix/store/2jp4swchmwbya9nf3f8psqmix5nd72kh-whois-5.3.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2jp4swchmwbya9nf3f8psqmix5nd72kh-whois-5.3.0/bin
patching script interpreter paths in /nix/store/2jp4swchmwbya9nf3f8psqmix5nd72kh-whois-5.3.0
checking for references to /build in /nix/store/2jp4swchmwbya9nf3f8psqmix5nd72kh-whois-5.3.0...
/nix/store/2jp4swchmwbya9nf3f8psqmix5nd72kh-whois-5.3.0
```
