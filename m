From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [17.09] qpdf: 6.0.0 -> 7.1.1
Date: Tue, 13 Feb 2018 11:54:05 +0000
Message-ID: <34925.c365245200@nixpkgs.nixlore.dev>
In-Reply-To: <34925@nixpkgs.nixlore.dev>
References: <34925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34925#issuecomment-365245200
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34925&attempt_id=6599ea58-6302-40a1-abb8-d65e9bde8aaf)

Partial log (click to expand)
```
fi
if [ -f doc/qpdf-manual.pdf ]; then \
	cp doc/qpdf-manual.pdf /nix/store/9dsifnbkhjvica4vjqnm0pd9gvrrbw9c-qpdf-7.1.1/share/doc/qpdf; \
fi
cp doc/*.1 /nix/store/9dsifnbkhjvica4vjqnm0pd9gvrrbw9c-qpdf-7.1.1/share/man/man1
post-installation fixup
gzipping man pages under /nix/store/9dsifnbkhjvica4vjqnm0pd9gvrrbw9c-qpdf-7.1.1/share/man/
stripping (with flags -S) in /nix/store/9dsifnbkhjvica4vjqnm0pd9gvrrbw9c-qpdf-7.1.1/lib  /nix/store/9dsifnbkhjvica4vjqnm0pd9gvrrbw9c-qpdf-7.1.1/bin
patching script interpreter paths in /nix/store/9dsifnbkhjvica4vjqnm0pd9gvrrbw9c-qpdf-7.1.1
/nix/store/9dsifnbkhjvica4vjqnm0pd9gvrrbw9c-qpdf-7.1.1
```
