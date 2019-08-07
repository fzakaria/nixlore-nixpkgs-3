From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chicken: fixes for chicken 5.1.0
Date: Wed, 07 Aug 2019 02:54:34 +0000
Message-ID: <66245.c518918953@nixpkgs.nixlore.dev>
In-Reply-To: <66245@nixpkgs.nixlore.dev>
References: <66245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66245#issuecomment-518918953
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a few problems introduced by ba189ee3b52db96cbd5d6ce4d66c247280ef0a68.  chicken itself has built since then, but is mostly broken, and egg2nix doesn't build.
