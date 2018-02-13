From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xz: set CONFIG_SHELL to /bin/sh, fix retained reference to bootstrap
Date: Tue, 13 Feb 2018 12:39:03 +0000
Message-ID: <34916.c365254956@nixpkgs.nixlore.dev>
In-Reply-To: <34916@nixpkgs.nixlore.dev>
References: <34916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34916#issuecomment-365254956
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst mostly I was referring to 700e21d6dac4683ef40f20127a6eb2a74b9bd8c6.  Your nixpkgs seems plenty new.

Thanks for the invocation goodness! That command produces no output for me since the `--check` fails :).  I guess that's not what you're seeing.... probably the nix-daemon used matters, unless running as root? Either way it fails for me, hmm.
