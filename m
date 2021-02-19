From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add Emacs packages: apheleia, isearch-prop, isearch-plus
Date: Fri, 19 Feb 2021 18:32:12 +0000
Message-ID: <81061.c782260063@nixpkgs.nixlore.dev>
In-Reply-To: <81061@nixpkgs.nixlore.dev>
References: <81061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81061#issuecomment-782260063
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leungbk I've done a bunch of minor nit fixups, but I lost energy once I realised that `name = "foo"` was set (all packages in this PR lacks a version identifier).

Could you fix that and maybe make sure that the packages are up to date? Once that's done we can go ahead with this.
