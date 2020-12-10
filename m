From: "yipengsun" <yipengsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Add `buildNixShellImage`
Date: Thu, 10 Dec 2020 17:58:23 +0000
Message-ID: <78967.c742690292@nixpkgs.nixlore.dev>
In-Reply-To: <78967@nixpkgs.nixlore.dev>
References: <78967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78967#issuecomment-742690292
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This tool looks really nice for preserving development environment for teams that don't universally use nix! However, given that nix is introducing flakes and `nix-shell` seems to be replaced by `nix develop`, how much tweak is needed to make this work with the flake workflow?

Thanks.
