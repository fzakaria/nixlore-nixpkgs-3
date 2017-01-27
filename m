From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Add a script that "diffs" nix environment generations
Date: Fri, 27 Jan 2017 14:01:19 +0000
Message-ID: <22156.rc98207061@nixpkgs.nixlore.dev>
In-Reply-To: <22156@nixpkgs.nixlore.dev>
References: <22156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22156#discussion_r98207061
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/lib_bash/temp b/maintainers/scripts/lib_bash/temp
> @@ -0,0 +1,27 @@
> +#!/bin/bash

This probably shouldn't have a shebang if it's only meant to be sourced.

If it should have a shebang, probably should have it match the one in nix-diff.sh at least.
