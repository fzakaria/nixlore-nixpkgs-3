From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release: pass individual netboot files through
Date: Sat, 21 Jul 2018 08:41:31 +0000
Message-ID: <43805.c406781224@nixpkgs.nixlore.dev>
In-Reply-To: <43805@nixpkgs.nixlore.dev>
References: <43805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43805#issuecomment-406781224
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the wrong approach, since the files are exposed via hydra using the derivation's metadata and can thus be downloaded separately already.
