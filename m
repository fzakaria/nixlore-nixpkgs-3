From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python scikitlearn: fails to build since openblas update
Date: Sat, 16 Jan 2016 14:38:58 +0000
Message-ID: <10983.c172212773@nixpkgs.nixlore.dev>
In-Reply-To: <10983@nixpkgs.nixlore.dev>
References: <10983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10983#issuecomment-172212773
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shall I just make a copy of default.nix named 0.2.14.nix

This one. I don't like to add version parameters to expressions because it gets complicated if we need to add version-specific fixes later.
