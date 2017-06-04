From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs manual: advise against overriding whole phases
Date: Sun, 04 Jun 2017 20:40:29 +0000
Message-ID: <26345.c306065438@nixpkgs.nixlore.dev>
In-Reply-To: <26345@nixpkgs.nixlore.dev>
References: <26345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26345#issuecomment-306065438
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something weird happened. Apparently I did not post this message:

I have a working update to setup.sh that implements my above proposition in https://github.com/layus/nixpkgs/commit/66a2bdeb922a9ade5a7f1b031f362965e7ecc8ef

To test on only one package, you will need overrideSetup from pkgs/stdenv/adapters.nix.
In particular, it works for #26209.
