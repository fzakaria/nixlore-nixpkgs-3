From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elm: add the platform and helpful scripts
Date: Fri, 14 Aug 2015 08:53:51 +0000
Message-ID: <9233.c131030251@nixpkgs.nixlore.dev>
In-Reply-To: <9233@nixpkgs.nixlore.dev>
References: <9233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9233#issuecomment-131030251
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch looks fine to me. I wonder about two things:
1. Why don't the packages live underneath `pkgs/development/pkgs/development/elm-modules`? Putting them underneath the compiler is unusual in Nixpkgs.
2. What is the reason for duplicating Haskell build expressions like `elm-compiler` rather than using the ones we already have?
