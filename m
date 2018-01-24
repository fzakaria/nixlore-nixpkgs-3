From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: fix extraction of submodule hashes on latest git
Date: Wed, 24 Jan 2018 18:18:55 +0000
Message-ID: <34232.c360225811@nixpkgs.nixlore.dev>
In-Reply-To: <34232@nixpkgs.nixlore.dev>
References: <34232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34232#issuecomment-360225811
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds like we're using some porcelain commands intended for human consumption where we should be using something more low-level and machine-parseable.

But let's have it fixed for now.
