From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: closure-size: halive is broken
Date: Tue, 12 Apr 2016 10:04:00 +0000
Message-ID: <12659.c208828212@nixpkgs.nixlore.dev>
In-Reply-To: <12659@nixpkgs.nixlore.dev>
References: <12659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12659#issuecomment-208828212
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat, thank you, cleaning up the corrupted .drv files just worked!

As of staging `a310fd4662fde6aa907d78af9e3e57b2b1510f76` the `nix-shell -p haskellPackages.halive` successfully enters the shell.
