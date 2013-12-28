From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ati-drivers: fix download
Date: Sat, 28 Dec 2013 16:54:21 +0000
Message-ID: <1380.c31300089@nixpkgs.nixlore.dev>
In-Reply-To: <1380@nixpkgs.nixlore.dev>
References: <1380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1380#issuecomment-31300089
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy: IMHO this should have some deeper support -- some non-redistributable flag in nix store, so you can't even copy these by nix-copy-closure, etc.
