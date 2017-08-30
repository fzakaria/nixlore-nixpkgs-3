From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_error:_file_=E2=80=98nixpkgs/nixos=E2=80=99_was_not_found_i?= =?utf-8?q?n_the_Nix_search_path_(add_it_using_$NIX=5FPATH_or_-I)?=
Date: Wed, 30 Aug 2017 19:51:21 +0000
Message-ID: <28763.c326099922@nixpkgs.nixlore.dev>
In-Reply-To: <28763@nixpkgs.nixlore.dev>
References: <28763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28763#issuecomment-326099922
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've sorted this out via IRC. The "nixos" channel was renamed via nix-channel.

```bash
sudo nix-channel --add https://nixos.org/channels/nixos-17.03 nixos
```
