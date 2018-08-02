From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia Driver Failure on GeForce GTX 1050 Ti
Date: Thu, 02 Aug 2018 01:21:38 +0000
Message-ID: <44284.c409774759@nixpkgs.nixlore.dev>
In-Reply-To: <44284@nixpkgs.nixlore.dev>
References: <44284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44284#issuecomment-409774759
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It shouldn't impact much, though if you want to update to the latest channel version just do `git rebase COMMIT_SHA` after `git fetch upstream master` and then rerun `nixos-rebuild -I nixpkgs=PATH_TO_NIXPKGS`. I look at the SHAs here, https://howoldis.herokuapp.com/.
