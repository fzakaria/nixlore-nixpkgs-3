From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icdiff: 1.9.0 -> 1.9.1
Date: Sun, 07 Jan 2018 21:55:47 +0000
Message-ID: <33583.r87111465@nixpkgs.nixlore.dev>
In-Reply-To: <33583@nixpkgs.nixlore.dev>
References: <33583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33583#pullrequestreview-87111465
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
these derivations will be built:
  /nix/store/9b3r5kh9sgv0884zyrldirl1jsmlbyw8-source.drv
  /nix/store/1am8w7m792sxhq2xrl4gqn55a3gxwzv3-icdiff-1.9.1.drv
building path(s) ‘/nix/store/05923ggvjc79rwv4whdlh95wdr58nzc0-source’
/nix/store/zsn4rc9p48hsq6a53357fmk314b0ahg4-stdenv-darwin/setup: fork: Operation not permitted
/nix/store/zsn4rc9p48hsq6a53357fmk314b0ahg4-stdenv-darwin/setup: fork: Operation not permitted
builder for ‘/nix/store/9b3r5kh9sgv0884zyrldirl1jsmlbyw8-source.drv’ failed with exit code 254
cannot build derivation ‘/nix/store/1am8w7m792sxhq2xrl4gqn55a3gxwzv3-icdiff-1.9.1.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/1am8w7m792sxhq2xrl4gqn55a3gxwzv3-icdiff-1.9.1.drv’ failed
```
