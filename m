From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc-bootstrap: missing bootstrap url for platform armv6l-linux
Date: Sun, 19 Mar 2023 15:43:34 +0000
Message-ID: <70411.c1475297936@nixpkgs.nixlore.dev>
In-Reply-To: <70411@nixpkgs.nixlore.dev>
References: <70411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70411#issuecomment-1475297936
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Encountering similar errors when doing `nix flake check` on a flake with output platform `armv5tel-linux`. Not sure if its related to this issue.

```console
$ nix flake check
warning: Empty last update token.
warning: Git tree '/home/shamrock/path/to/flake' is dirty
warning: Empty last update token.
error: missing bootstrap url for platform armv5te-unknown-linux-gnueabi
(use '--show-trace' to show detailed location information)
```
