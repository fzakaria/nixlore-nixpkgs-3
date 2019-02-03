From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgconfig: rename to pkg-config
Date: Sun, 03 Feb 2019 15:35:49 +0000
Message-ID: <55094.c460061881@nixpkgs.nixlore.dev>
In-Reply-To: <55094@nixpkgs.nixlore.dev>
References: <55094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55094#issuecomment-460061881
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Evaluation fails if I move it into aliases.nix, probably because it's an input for the stdenv and aliases.nix only comes after the stdenv bootstrap.
