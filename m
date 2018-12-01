From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fbreader: 0.99.4 -> 0.99.6, switch to fetchFromGitHub, add more build options
Date: Sat, 01 Dec 2018 22:31:41 +0000
Message-ID: <45840.c443463784@nixpkgs.nixlore.dev>
In-Reply-To: <45840@nixpkgs.nixlore.dev>
References: <45840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45840#issuecomment-443463784
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji, fbreader won't build on more recent curl (due to #49514) :(

https://github.com/geometer/FBReader/issues/310
https://hydra.nixos.org/jobset/nixos/trunk-combined#tabs-jobs
