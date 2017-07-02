From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Sun, 02 Jul 2017 21:27:06 +0000
Message-ID: <26805.c312518011@nixpkgs.nixlore.dev>
In-Reply-To: <26805@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#issuecomment-312518011
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/ferm.nix is an example, and my guess is that your tests need to be written in that directory, AFAIK, but your question was slightly ambiguous, so I might have told you something you already know. 

If you just want to test an individual package during build time, there are phases for that.
