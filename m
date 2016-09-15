From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mplayer: fix on darwin
Date: Thu, 15 Sep 2016 07:28:49 +0000
Message-ID: <18577.c247256657@nixpkgs.nixlore.dev>
In-Reply-To: <18577@nixpkgs.nixlore.dev>
References: <18577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18577#issuecomment-247256657
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rasendubi I ran nox-review on nixos, looks like this isn't `mplayer` but `kde4.kmplayer`.
I guess it's fine since hydra does not even build that.
