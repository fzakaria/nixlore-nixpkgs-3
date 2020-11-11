From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/strings: guard against an easy mistake
Date: Wed, 11 Nov 2020 10:16:55 +0000
Message-ID: <44928.c725335670@nixpkgs.nixlore.dev>
In-Reply-To: <44928@nixpkgs.nixlore.dev>
References: <44928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44928#issuecomment-725335670
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not really in favor of these. [..] The problem was that people starting exposing every configure flag as Nix function arguments...

@edolstra What's the rationale for merging it? Did something change in the last 2 years?

EDIT: Change just seems to be about asserting `isString feat`, I see.
