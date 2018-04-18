From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {cc,bintools}-wrapper: fix removal of unsupported hardening flags
Date: Wed, 18 Apr 2018 20:44:48 +0000
Message-ID: <38941.c382523341@nixpkgs.nixlore.dev>
In-Reply-To: <38941@nixpkgs.nixlore.dev>
References: <38941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38941#issuecomment-382523341
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I forgot about the order change. That was the one controversial part of @cstrahan's original PR IIRC---I wish we had landed the rest without that so we could just bikeshed that part separately.

So either changing the order back (quite a can of worms), or adding the GHC patch is the right order.
