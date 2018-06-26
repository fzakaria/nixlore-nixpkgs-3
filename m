From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mouse not configurable on plasma 5.13
Date: Tue, 26 Jun 2018 02:28:26 +0000
Message-ID: <42548.c400157274@nixpkgs.nixlore.dev>
In-Reply-To: <42548@nixpkgs.nixlore.dev>
References: <42548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42548#issuecomment-400157274
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is super odd. I get the error on 2 different machines. I'll try to reproduce this in a VM with minimal config. According to ```ldd```, ```systemsettings5``` doesn't reference ```libinput``` which I would assume that it does.
