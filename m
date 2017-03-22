From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-prefetch-url --unpack needs unzip or it fails
Date: Wed, 22 Mar 2017 16:55:41 +0000
Message-ID: <24213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24213
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
$ nix-prefetch-url --unpack ...
downloading ...
unpacking...
error: executing 'unzip': No such file or directory
```

It seems this is an oversight. `unzip` should be installed as a dependency of `nix-prefetch-url` either visibly or invisibly.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24213
