From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs master breaks nixops
Date: Thu, 22 Mar 2018 22:08:06 +0000
Message-ID: <34253.c375473507@nixpkgs.nixlore.dev>
In-Reply-To: <34253@nixpkgs.nixlore.dev>
References: <34253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34253#issuecomment-375473507
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a major release blocker. We need to have a working nixops version in 18.03 beta so people can test before the final.

@rbvermaa @domenkozar Could one of you please change the config of [nixops:master jobset](https://hydra.nixos.org/jobset/nixops/master#tabs-configuration) and bump the nixpkgs branch to `release-18.03`? I've verified that this fixes the problem [on another Hydra](https://hydra.mayflower.de/jobset/nixops/master#tabs-configuration) because I lack the privileges to modify the jobset on hydra.nixos.org.
