From: "bhairavah" <bhairavah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use nix-shell from a user account
Date: Mon, 05 Feb 2018 23:37:46 +0000
Message-ID: <5712.c363258660@nixpkgs.nixlore.dev>
In-Reply-To: <5712@nixpkgs.nixlore.dev>
References: <5712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5712#issuecomment-363258660
X-GitHub-Login: bhairavah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i can !

bhairava@nether:~/cardano-sl$ nix-shell
Error in tempdir() using /run/user/0/nix-shell.XXXXXX: Could not create directory /run/user/0/nix-shell.hGlRc6: Permission denied at /nix/store/gy4yv67gv3j6in0lalw37j353zdmfcwm-nix-1.11.16/lib/perl5/site_perl/5.24.3/x86_64-linux-thread-multi/Nix/Utils.pm line 45.
