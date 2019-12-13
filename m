From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/types: Introduce lazyAttrsOf
Date: Fri, 13 Dec 2019 00:35:07 +0000
Message-ID: <70138.c565249873@nixpkgs.nixlore.dev>
In-Reply-To: <70138@nixpkgs.nixlore.dev>
References: <70138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70138#issuecomment-565249873
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth I updated the code with your suggestion. I've decided to use `emptyValue` to represent such an empty value, since `placeholder` is already a builtin nix function name, and it really represents an empty value. See commit https://github.com/NixOS/nixpkgs/pull/70138/commits/df5478f8511fb6bb36c8db73cb29b3f99ceb5a72. I updated the tests and the documentation on this too. Let me know if this looks good to you
