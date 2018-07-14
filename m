From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: respect meta.version in fetchurl output hash
Date: Sat, 14 Jul 2018 06:51:40 +0000
Message-ID: <43510.c405003895@nixpkgs.nixlore.dev>
In-Reply-To: <43510@nixpkgs.nixlore.dev>
References: <43510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43510#issuecomment-405003895
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth that `strcrypt` should be reversible

1. update version
2. build
3. observe hash mismatch
4. Convert hash from error message using `(strcrypt name)^(-1)` into input hash.

Or maybe I don't see something?
