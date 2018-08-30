From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] extract_url: init at 1.6.2
Date: Thu, 30 Aug 2018 15:07:53 +0000
Message-ID: <45624.c417353826@nixpkgs.nixlore.dev>
In-Reply-To: <45624@nixpkgs.nixlore.dev>
References: <45624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45624#issuecomment-417353826
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45624&attempt_id=96dd9290-6d64-408b-9716-965393855707)

Attempted: extract_url

Partial log (click to expand)
```
# install-man
install -m 755 -d /nix/store/7yr8kc8c3gx7r6znx0mgxv3alqvib96w-extract_url-1.6.2/share/man/man1
install -m 644 *.1 /nix/store/7yr8kc8c3gx7r6znx0mgxv3alqvib96w-extract_url-1.6.2/share/man/man1
post-installation fixup
gzipping man pages under /nix/store/7yr8kc8c3gx7r6znx0mgxv3alqvib96w-extract_url-1.6.2/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/7yr8kc8c3gx7r6znx0mgxv3alqvib96w-extract_url-1.6.2/bin
patching script interpreter paths in /nix/store/7yr8kc8c3gx7r6znx0mgxv3alqvib96w-extract_url-1.6.2
/nix/store/7yr8kc8c3gx7r6znx0mgxv3alqvib96w-extract_url-1.6.2/bin/extract_url: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/xhir85mv5mfwdkbisnx3bl9h6agjmix4-perl-5.28.0/bin/perl"
/nix/store/7yr8kc8c3gx7r6znx0mgxv3alqvib96w-extract_url-1.6.2
```
