From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arbtt doesn't build on unstable
Date: Sun, 07 Jan 2018 16:00:26 +0000
Message-ID: <33363.c355832483@nixpkgs.nixlore.dev>
In-Reply-To: <33363@nixpkgs.nixlore.dev>
References: <33363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33363#issuecomment-355832483
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iblech I would add an override for now because there a few steps before the fix will appear in nixos-unstable -- 1. PR merged, 2.the regular update with hackage2nix, 3. channel update.
