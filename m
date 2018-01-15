From: "bryaan" <bryaan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python3-3.6.4 could not download from any binary cache
Date: Mon, 15 Jan 2018 22:33:03 +0000
Message-ID: <33852.c357804016@nixpkgs.nixlore.dev>
In-Reply-To: <33852@nixpkgs.nixlore.dev>
References: <33852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33852#issuecomment-357804016
X-GitHub-Login: bryaan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe should have looked at nixos-install script in first place.  Looks like they use nix-env for install and the fallback command must go in `extraBuildFlags`.  Will try it out later and report back.  That is if my inexplicable network error persists at home.
