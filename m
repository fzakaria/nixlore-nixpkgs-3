From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.hfsevents fails to build on darwin
Date: Sat, 23 Mar 2019 16:28:01 +0000
Message-ID: <58028.c475883663@nixpkgs.nixlore.dev>
In-Reply-To: <58028@nixpkgs.nixlore.dev>
References: <58028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58028#issuecomment-475883663
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That commit configures `hackage2nix` which generates that file, so it takes another run of that tool before the configured changes take effect. b23f9e540fd84a0238752050af94372b025abc6a has the update.
