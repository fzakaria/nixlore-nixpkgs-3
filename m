From: "rbvermaa" <rbvermaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typescript: add package
Date: Wed, 21 May 2014 13:52:01 +0000
Message-ID: <2712.c43756604@nixpkgs.nixlore.dev>
In-Reply-To: <2712@nixpkgs.nixlore.dev>
References: <2712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2712#issuecomment-43756604
X-GitHub-Login: rbvermaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps it works if it doesn't have any Node dependencies (except for node itself). Anyway, still might be better to use npm2nix, as it'll make updating easier, as well as keeping meta information and dependencies up to date.
