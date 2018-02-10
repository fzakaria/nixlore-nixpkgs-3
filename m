From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostwriter: init at 1.5.0
Date: Sat, 10 Feb 2018 18:31:21 +0000
Message-ID: <34815.c364678776@nixpkgs.nixlore.dev>
In-Reply-To: <34815@nixpkgs.nixlore.dev>
References: <34815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34815#issuecomment-364678776
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34815&attempt_id=007e3a28-f3fc-4ca6-8a0a-95c68c4baf02)

Partial log (click to expand)
```
                                                                    ^~~~~
src/sundown/html.c:524:108: warning: unused parameter 'opaque' [-Wunused-parameter]
 toc_link(struct buf *ob, const struct buf *link, const struct buf *title, const struct buf *content, void *opaque)
                                                                                                            ^~~~~~
src/sundown/markdown.c: In function 'htmlblock_end_tag':
src/sundown/markdown.c:1829:22: warning: unused parameter 'rndr' [-Wunused-parameter]
  struct sd_markdown *rndr,
                      ^~~~
builder for '/nix/store/iy2pr2g8bi36lyxpr28nbxripnbvsxd4-ghostwriter-1.5.0.drv' failed with exit code 2
error: build of '/nix/store/iy2pr2g8bi36lyxpr28nbxripnbvsxd4-ghostwriter-1.5.0.drv' failed
```
