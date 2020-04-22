From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build airsonic from source and allow patches
Date: Wed, 22 Apr 2020 12:21:23 +0000
Message-ID: <85714.c617745671@nixpkgs.nixlore.dev>
In-Reply-To: <85714@nixpkgs.nixlore.dev>
References: <85714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85714#issuecomment-617745671
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, it looks like you can't use mavenix in nixpkgs, or at least you have to use it in a completely different fashion -- pre-download it and include it in the .nix files for that package?
