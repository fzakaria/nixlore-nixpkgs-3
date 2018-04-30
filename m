From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: fix stdenv.system check -- should be hostPlatform
Date: Mon, 30 Apr 2018 03:34:47 +0000
Message-ID: <39666.c385307710@nixpkgs.nixlore.dev>
In-Reply-To: <39666@nixpkgs.nixlore.dev>
References: <39666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39666#issuecomment-385307710
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sounds like something that could be fixed in stdenv as well, given that isx86_64 et al already refer to hostPlatform ones.

I think leaving it this way was done "on purpose" to accommodate something; I agree that it seems like a stdenv bug to have `stdenv.isFoo` not describe the system in `stdenv.system`, but I figured I'd save that battle for a different day :D.

cc @Ericson2314 who may know more.
