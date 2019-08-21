From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.03] ghcjs-ng: Enable Hydra builds
Date: Wed, 21 Aug 2019 02:11:48 +0000
Message-ID: <65722.r277526916@nixpkgs.nixlore.dev>
In-Reply-To: <65722@nixpkgs.nixlore.dev>
References: <65722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65722#pullrequestreview-277526916
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi! Thanks for the contribution.

As is usual with the stable branch, [all changes have to go through master first, then the change can be backported with cherry-pick](https://nixos.org/nixpkgs/manual/#submitting-changes-stable-release-branches).

I see that [it currently is still disabled](https://github.com/NixOS/nixpkgs/blob/249b4ad942811160ea22aaa772283e991cc9329f/pkgs/development/compilers/ghcjs-ng/default.nix#L108) on master. This would have to be first changed on master.
