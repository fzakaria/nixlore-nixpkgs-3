From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rPackages.Rhdf5lib: avoid vendored libraries
Date: Wed, 30 Dec 2026 09:49:04 +0000
Message-ID: <609123.rc5096560250@nixpkgs.nixlore.dev>
In-Reply-To: <609123.rc5096302954@nixpkgs.nixlore.dev>
References: <609123@nixpkgs.nixlore.dev> <609123.rc5096302954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609123#discussion_r5096560250
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix

We're not using the censored lib, but the one from nixpkgs. However, apparently it doesn't need compilation, so the buildinputs may not be needed.
