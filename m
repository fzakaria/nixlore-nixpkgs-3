From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update spotify to 0.9.0.133
Date: Fri, 03 May 2013 09:48:18 +0000
Message-ID: <498.c17386475@nixpkgs.nixlore.dev>
In-Reply-To: <498@nixpkgs.nixlore.dev>
References: <498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498#issuecomment-17386475
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it documented somwhere what is or isn't going into the channel? Hydra + channel is a mystery to me.

I looked at mirrors.nix and fetchurl/builder.sh and see how nixos.org/tarballs thing being used. And that there is a preferHashedMirrors variable. Great!

I've had to build a bunch of perl modules lately and some of them failed to download. So I guess that only means they were not part of the channel?
