From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] secp256k1: 2016-11-27 -> 2017-12-18
Date: Tue, 26 Dec 2017 09:33:16 +0000
Message-ID: <32919.c353945735@nixpkgs.nixlore.dev>
In-Reply-To: <32919@nixpkgs.nixlore.dev>
References: <32919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32919#issuecomment-353945735
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought you needed to set `doCheck = true` to run tests, and since we don't, I set those flags, which AFAIU simply install tests, rather than run them.
