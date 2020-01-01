From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Change types.attrs to recursively merge
Date: Wed, 01 Jan 2020 01:55:02 +0000
Message-ID: <76760.c570013715@nixpkgs.nixlore.dev>
In-Reply-To: <76760@nixpkgs.nixlore.dev>
References: <76760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76760#issuecomment-570013715
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a fan of this `attrs` type because it's very much like `attrsOf unspecified` in that the values aren't given a type. In my opinion `attrs` should be deprecated and at the relevant locations replaced with whatever the fully specified type is. See also NixOS/rfcs#42 and https://github.com/NixOS/nixpkgs/pull/75584 which is relevant for this.
