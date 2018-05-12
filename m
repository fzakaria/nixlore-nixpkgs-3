From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xquartz: fix build
Date: Sat, 12 May 2018 23:08:44 +0000
Message-ID: <40407.c388589508@nixpkgs.nixlore.dev>
In-Reply-To: <40407@nixpkgs.nixlore.dev>
References: <40407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40407#issuecomment-388589508
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat can you check out this failure on Hydra:

https://hydra.nixos.org/build/74047022

It might be caused by my commit, but I honestly have no idea what is going on there. It could be unrelated but I'm not sure if anyone else has been messing with xorg stuff.
