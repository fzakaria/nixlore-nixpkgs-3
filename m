From: "nek0" <nek0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vym: 2.6.11 -> 2.7.0
Date: Sun, 17 Nov 2019 10:11:47 +0000
Message-ID: <73483.c554731129@nixpkgs.nixlore.dev>
In-Reply-To: <73483@nixpkgs.nixlore.dev>
References: <73483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73483#issuecomment-554731129
X-GitHub-Login: nek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please add also `wrapQtAppsHook` in `nativeBuildInputs` or the executable probably won't run properly. The underlying issue is described in [this manual section](https://hydra.nixos.org/build/96804884/download/1/nixpkgs/manual.html#sec-language-qt).  
Also bear in mind that version 2.7.1 of vym is not intended to be stable at the moment.
