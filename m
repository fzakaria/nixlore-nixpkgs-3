From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atom, atom-beta: fixed #42730
Date: Thu, 05 Jul 2018 16:55:11 +0000
Message-ID: <42769.c402787011@nixpkgs.nixlore.dev>
In-Reply-To: <42769@nixpkgs.nixlore.dev>
References: <42769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42769#issuecomment-402787011
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@szeck87 the `nixos-unstable` channel lags behind `master` because it only advances if a defined set of tests succeed on Hydra, see: https://hydra.nixos.org/job/nixos/trunk-combined/tested#tabs-constituents

The last evaluation with all tests passed was https://hydra.nixos.org/build/76782747 , three days ago.
Right now other failures are blocking the channel. Please be patient, or install the latest version from your own clone of `master`  :smile:
