From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nix-shell -p qt5.base" fails on 2nd run
Date: Sun, 11 Oct 2015 15:49:13 +0000
Message-ID: <10273.c147212479@nixpkgs.nixlore.dev>
In-Reply-To: <10273@nixpkgs.nixlore.dev>
References: <10273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10273#issuecomment-147212479
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should use `mktemp -d` to create the temporary directory instead of giving it a deterministic name.
