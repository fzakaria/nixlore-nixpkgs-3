From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnumeric: try fixing darwin build by upstream patch
Date: Thu, 20 Jun 2019 06:13:26 +0000
Message-ID: <63555.c503890410@nixpkgs.nixlore.dev>
In-Reply-To: <63555@nixpkgs.nixlore.dev>
References: <63555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63555#issuecomment-503890410
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7: it seems your borg machine has a bad combination of `--max-jobs` and the number of users.
> error: all build users are currently in use; consider creating additional users and adding them to the 'nixbld' group

In any case, testing stuff like this will be hard until the darwin part of Hydra.nixos.org works well again.  ATM it seems even unable to run a single build step (for days at least).
