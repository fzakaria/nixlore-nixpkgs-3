From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htop: patch to (optionally) hide programme paths
Date: Mon, 17 Aug 2015 22:44:37 +0000
Message-ID: <9307.c131984914@nixpkgs.nixlore.dev>
In-Reply-To: <9307@nixpkgs.nixlore.dev>
References: <9307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9307#issuecomment-131984914
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the patch cannot be applied to the current release version, how about switching our version of `htop` to the current HEAD of the upstream git repository? I'd really like to avoid creating a Nix-specific fork of this package by adding patches in a way upstream is unaware of.
