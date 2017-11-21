From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bfd, opcodes: Init separate derivations for binutils libraries
Date: Tue, 21 Nov 2017 04:31:44 +0000
Message-ID: <30484.c345913894@nixpkgs.nixlore.dev>
In-Reply-To: <30484@nixpkgs.nixlore.dev>
References: <30484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30484#issuecomment-345913894
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've fixed pdf2djvu in 0b9cd7ad0f3c3aad8553a597bd69453e046df26f and forced the others to expect that `windres` is missing without testing in 4f73b3162b117178b26beecc73cbb532290ae03f. (Feel free to fix the latter without setting internal autoconf variables if you want to.)
