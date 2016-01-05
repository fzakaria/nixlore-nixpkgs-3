From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python buildout is broken after change to use wheels internally
Date: Tue, 05 Jan 2016 14:56:50 +0000
Message-ID: <12141.c169023975@nixpkgs.nixlore.dev>
In-Reply-To: <12141@nixpkgs.nixlore.dev>
References: <12141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12141#issuecomment-169023975
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@datakurre for namespaces, I'll take a look as soon as I find some time. We should really fix this issue.

For `overrideDerivation` see http://lists.science.uu.nl/pipermail/nix-dev/2015-March/016452.html and https://github.com/NixOS/nixpkgs/issues/4855
