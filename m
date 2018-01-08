From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pdf-tools doesn't build epdfinfo binary
Date: Mon, 08 Jan 2018 11:58:47 +0000
Message-ID: <33296.c355948161@nixpkgs.nixlore.dev>
In-Reply-To: <33296@nixpkgs.nixlore.dev>
References: <33296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33296#issuecomment-355948161
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think this is easily fixable in the generator. I would just override `melpaPackages.pdf-tools` with a part of the expression from `emacs-packages.nix`.

Yep, that's what the overrides are for. I don't want the generator to worry much about anything besides fetching packages and identifying dependencies.
