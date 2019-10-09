From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitlab: 12.1.6 -> 12.3.5, bundler: 1.17.2 -> 1.17.3
Date: Wed, 09 Oct 2019 11:01:03 +0000
Message-ID: <70216.c539951782@nixpkgs.nixlore.dev>
In-Reply-To: <70216@nixpkgs.nixlore.dev>
References: <70216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70216#issuecomment-539951782
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@talyz try changing the hash to something different and re-run the build. If your /nix/store already has a fixed-output derivation with the given hash it won't try and re-download the dependency and you won't see the issue.
