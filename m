From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] lib: modules: clear documentation of priority overrides hierarchy
Date: Wed, 25 Sep 2019 02:51:44 +0000
Message-ID: <69397.c534828524@nixpkgs.nixlore.dev>
In-Reply-To: <69397@nixpkgs.nixlore.dev>
References: <69397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69397#issuecomment-534828524
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hold on, there's a mix-up here. I'm pretty sure that the priorities used by `nix-env` (the `meta.priority` field of derivations) have nothing at all to do with NixOS option system priorities, they are completely separate things that just happen to both be named the same.
