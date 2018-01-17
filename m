From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kernel: fix cross compilation
Date: Wed, 17 Jan 2018 14:32:54 +0000
Message-ID: <33813.c358321988@nixpkgs.nixlore.dev>
In-Reply-To: <33813@nixpkgs.nixlore.dev>
References: <33813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33813#issuecomment-358321988
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All the `*Platform`s have a `platform` field, for the record. I agree its an ugly grab-bag of program-specific settings though, and I hope to gradually get rid of it.

You don't need to cross compile, you can pass `localSystem` to nixpkgs which has the same structure as the `*Platform`s. I'd write you an example now, but I'm on my phone. The manual is now a bit better in this stuff though.
