From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders.nix: add writeShellScriptBin builder
Date: Wed, 15 Mar 2017 17:20:02 +0000
Message-ID: <19050.c286815404@nixpkgs.nixlore.dev>
In-Reply-To: <19050@nixpkgs.nixlore.dev>
References: <19050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19050#issuecomment-286815404
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, the rebuild is not a problem per se, if we want this change we can put it into staging. Preferably along with some other change that'd also require a mass rebuild.
