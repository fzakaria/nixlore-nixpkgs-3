From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 1.4.0 -> 1.4.1
Date: Sat, 04 Nov 2017 18:08:47 +0000
Message-ID: <31231.r74261832@nixpkgs.nixlore.dev>
In-Reply-To: <31231@nixpkgs.nixlore.dev>
References: <31231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31231#pullrequestreview-74261832
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Success for system: x86_64-darwin

```
gzipping man pages under /nix/store/nfvckrxcmv8lvrqngkqrkp8afch9r417-maxima-5.40.0/share/man/
stripping (with flags -S) in /nix/store/nfvckrxcmv8lvrqngkqrkp8afch9r417-maxima-5.40.0/lib  /nix/store/nfvckrxcmv8lvrqngkqrkp8afch9r417-maxima-5.40.0/libexec  /nix/store/nfvckrxcmv8lvrqngkqrkp8afch9r417-maxima-5.40.0/bin
patching script interpreter paths in /nix/store/nfvckrxcmv8lvrqngkqrkp8afch9r417-maxima-5.40.0
/nix/store/nfvckrxcmv8lvrqngkqrkp8afch9r417-maxima-5.40.0/bin/.maxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/axikcsz4wh2qpi5zmlfsmm4jx8wm8s1g-bash-4.4-p12/bin/sh"
/nix/store/nfvckrxcmv8lvrqngkqrkp8afch9r417-maxima-5.40.0/bin/.rmaxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/axikcsz4wh2qpi5zmlfsmm4jx8wm8s1g-bash-4.4-p12/bin/sh"
/nix/store/nfvckrxcmv8lvrqngkqrkp8afch9r417-maxima-5.40.0/bin/.xmaxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/axikcsz4wh2qpi5zmlfsmm4jx8wm8s1g-bash-4.4-p12/bin/sh"
/nix/store/nfvckrxcmv8lvrqngkqrkp8afch9r417-maxima-5.40.0/libexec/maxima/5.40.0/mgnuplot: interpreter directive changed from "/bin/sh" to "/nix/store/axikcsz4wh2qpi5zmlfsmm4jx8wm8s1g-bash-4.4-p12/bin/sh"
copying 1 paths...
copying path '/nix/store/nfvckrxcmv8lvrqngkqrkp8afch9r417-maxima-5.40.0'...
/nix/store/nfvckrxcmv8lvrqngkqrkp8afch9r417-maxima-5.40.0
```

Reviewed-by: GrahamcOfBorg <GrahamcOfBorg@users.noreply.github.com>
