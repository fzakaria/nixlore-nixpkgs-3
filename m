From: "cheecheeo" <cheecheeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libopus doesn't compile
Date: Mon, 23 Nov 2015 18:29:35 +0000
Message-ID: <11232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11232
X-GitHub-Login: cheecheeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On commit 33292cd618c5e50eab38cd50fce48565709e93ab

```
% nix-env --file $NIXPKGS -iA libopus
...
checking for C99 variable-size arrays... yes
checking for cos in -lm... yes
./configure: 12810: ./configure.lineno: Bad substitution
builder for ‘/nix/store/rpv9jqpbfgnnpb8vqpysbd71dqxdr6nw-libopus-1.1.drv’ failed with exit code 2
error: build of ‘/nix/store/rpv9jqpbfgnnpb8vqpysbd71dqxdr6nw-libopus-1.1.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11232
