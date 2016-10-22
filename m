From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zk-shell:: init at 1.0.0
Date: Sat, 22 Oct 2016 02:44:19 +0000
Message-ID: <19538.c255502777@nixpkgs.nixlore.dev>
In-Reply-To: <19538@nixpkgs.nixlore.dev>
References: <19538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19538#issuecomment-255502777
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't evaluate for me:

```
$ nix-build -A zk-shell
error: undefined variable ‘readline’ at /Users/copumpkin/Sandbox/nixpkgs/pkgs/applications/misc/zk-shell/default.nix:15:42
```
