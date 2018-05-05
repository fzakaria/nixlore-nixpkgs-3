From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TLS support is not available in Evolution's calendar view
Date: Sat, 05 May 2018 09:56:30 +0000
Message-ID: <39910.c386794098@nixpkgs.nixlore.dev>
In-Reply-To: <39910@nixpkgs.nixlore.dev>
References: <39910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39910#issuecomment-386794098
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry but could you give me quick directions on how to override `<nixpkgs>` ? When I try it, I have to recompile my whole system from source :-/

What I'm currently trying is to copy the directory: `/nix/var/nix/profiles/per-user/root/channels/nixos/`, applying the patch, and then `nixos-rebuild test -I nixpkgs=/my/new/nixpkgs`.
