From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tinc module fails if private key missing
Date: Wed, 11 Feb 2015 04:36:41 +0000
Message-ID: <6195.c73833261@nixpkgs.nixlore.dev>
In-Reply-To: <6195@nixpkgs.nixlore.dev>
References: <6195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6195#issuecomment-73833261
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correction to what I wrote before: I had to set the tinc package to `pkgs.tinc` to get my configuration working. But I'm not sure it's related to this module.

I'm closing this bug because I'm not sure tinc_pre works with my tinc network with any configuration at all, but please consider my note in the previous comment about not creating an ED25519 key if there's already an RSA key :-)
