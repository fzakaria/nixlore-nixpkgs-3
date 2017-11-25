From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs does not evaluate
Date: Sat, 25 Nov 2017 06:34:01 +0000
Message-ID: <31884.c346922349@nixpkgs.nixlore.dev>
In-Reply-To: <31884@nixpkgs.nixlore.dev>
References: <31884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31884#issuecomment-346922349
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This idea originated here: https://botbot.me/freenode/nixos/2017-09-30/?msg=91752741&page=3

> I've fixed all the places that prevented it from evaluation (not very many) and got done what I wanted. Those were not very much (less than 20 files)

Could you submit the PR or show the changes?

> In all cases except cross compilation I was able to move throw/assert inside derivation, which still didn't allow build, but allowed evaluate more.

So, you were not able to fix the evaluation without some changes that can not be commited?
