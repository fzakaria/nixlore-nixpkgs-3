From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pdf-tools doesn't build epdfinfo binary
Date: Sun, 07 Jan 2018 13:43:42 +0000
Message-ID: <33296.c355823714@nixpkgs.nixlore.dev>
In-Reply-To: <33296@nixpkgs.nixlore.dev>
References: <33296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33296#issuecomment-355823714
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you're the original author. Do you perhaps have any insight?

I'm really not sure. I would start by comparing the output of `nix-build -A emacsPackagesNg.pdf-tools` and `nix-build -A emacsPackagesNg.melpaStablePackages.pdf-tools`.
