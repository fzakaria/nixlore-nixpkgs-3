From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [CI-test] jekyll: Update the dependencies
Date: Mon, 19 Feb 2018 20:57:49 +0000
Message-ID: <35199.c366801064@nixpkgs.nixlore.dev>
In-Reply-To: <35199@nixpkgs.nixlore.dev>
References: <35199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35199#issuecomment-366801064
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35199&attempt_id=7cce2d70-848d-45f3-8703-3e9184d832c1)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/jy8ivs2v4r9ncvwjdji5nvl2mvnrgr9s-ruby2.4.3-jemoji-0.9.0
checking for references to /build in /nix/store/4byicm79xc8lw5nkmrfv6cdw5bp0iphr-ruby2.4.3-jekyll-sitemap-1.2.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/554h1d7k9yy5d5bkh672zr739ari1nmn-ruby2.4.3-jekyll-mentions-1.2.0
patching script interpreter paths in /nix/store/jy8ivs2v4r9ncvwjdji5nvl2mvnrgr9s-ruby2.4.3-jemoji-0.9.0
checking for references to /build in /nix/store/jy8ivs2v4r9ncvwjdji5nvl2mvnrgr9s-ruby2.4.3-jemoji-0.9.0...
patching script interpreter paths in /nix/store/554h1d7k9yy5d5bkh672zr739ari1nmn-ruby2.4.3-jekyll-mentions-1.2.0
checking for references to /build in /nix/store/554h1d7k9yy5d5bkh672zr739ari1nmn-ruby2.4.3-jekyll-mentions-1.2.0...
building '/nix/store/76gz6q0npppvcdixn3b152l84wcjhr1j-jekyll-3.7.2.drv'...
created 134 symlinks in user environment
/nix/store/12rkf8m2n59drsvi911nlxsajqmv7rx6-jekyll-3.7.2
```
