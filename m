From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elmPackages.elm 0.18.0 fails to build
Date: Tue, 21 Feb 2017 10:56:41 +0000
Message-ID: <22932.c281310571@nixpkgs.nixlore.dev>
In-Reply-To: <22932@nixpkgs.nixlore.dev>
References: <22932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22932#issuecomment-281310571
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails the same way with GHC 7, we need to figure out what package bump caused these issues.

@Zimmi48 I don't think so, it's still built by Hydra.
