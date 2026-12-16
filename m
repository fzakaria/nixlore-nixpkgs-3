From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autoPatchPkgConfigHook: init
Date: Wed, 16 Dec 2026 21:12:05 +0000
Message-ID: <394610.rc4953310756@nixpkgs.nixlore.dev>
In-Reply-To: <394610.patch.ad495e567fb3@nixpkgs.nixlore.dev>
References: <394610@nixpkgs.nixlore.dev> <394610.patch.ad495e567fb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394610#discussion_r4953310756
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/autoPatchPkgConfigHook.section.md b/doc/hooks/autoPatchPkgConfigHook.section.md

Please use one sentence per line.

Just reading this, I have no idea what ecosystem this is for. What is `Requires` in "replaces all packages listed in `Requires`"? Start by saying that this is for packages that use pkg-config, but [specific conditions]. Then say what it does. (This must be able to stand as its own page.)
