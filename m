From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: Don't use --tmpdir for mktemp
Date: Wed, 27 Aug 2014 09:10:42 +0000
Message-ID: <3806.c53544426@nixpkgs.nixlore.dev>
In-Reply-To: <3806@nixpkgs.nixlore.dev>
References: <3806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3806#issuecomment-53544426
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I'll use `${TMPDIR:-/tmp}` then, thanks :-/
