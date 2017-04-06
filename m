From: "Soundtoxin" <Soundtoxin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PCF fonts no longer selectable via lxappearance or via termite config
Date: Thu, 06 Apr 2017 07:07:45 +0000
Message-ID: <22607.c292087976@nixpkgs.nixlore.dev>
In-Reply-To: <22607@nixpkgs.nixlore.dev>
References: <22607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22607#issuecomment-292087976
X-GitHub-Login: Soundtoxin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran updates and noticed my fonts broke again. First thing I tried was changing 'lucy tewi' back to 'tewi' and all is well. Not sure if upstream reverted the change or if NixOS decided to go against upstream. Either way, it seems there's a chance the old font names are being used again, at least in the unstable branch.
