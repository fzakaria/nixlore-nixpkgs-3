From: "yipengsun" <yipengsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Add `buildNixShellImage`
Date: Mon, 15 Mar 2021 00:12:37 +0000
Message-ID: <78967.c799008805@nixpkgs.nixlore.dev>
In-Reply-To: <78967@nixpkgs.nixlore.dev>
References: <78967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78967#issuecomment-799008805
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the documentation, it is using `nix-build` as an example and for `drv`, I think I can just import my `shell.nix`. However, I'm confused about how to do this for a flake-based workflow. 

Naively I'd just use the backward-compatibility tool to "expose" my `devShell` to a `shell.nix` and then build from that. Can I do something similar without any compatibility tool?
