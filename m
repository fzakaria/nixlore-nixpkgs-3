From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-timesyncd fails at step STATE_DIRECTORY on semi-clean install
Date: Tue, 16 Jul 2019 19:07:08 +0000
Message-ID: <64922.c511946022@nixpkgs.nixlore.dev>
In-Reply-To: <64922@nixpkgs.nixlore.dev>
References: <64922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64922#issuecomment-511946022
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, there are 9 reports so far. It seems some people are running the .iso.

I am not questioning the relevance of this bug. I am just trying to figure why nobody I talked to so far has ever done that. With `the .iso` you are refering to the ISOs from the website? `nixos-generate-config` definitely adds a `stateVersion`. My main concern right now is that I do not see how people end up in that situation when following the standard installation procedures so we can properly test it now and in the future.
