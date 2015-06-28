From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `~/.profile` never gets called
Date: Sun, 28 Jun 2015 08:02:55 +0000
Message-ID: <5200.c116218562@nixpkgs.nixlore.dev>
In-Reply-To: <5200@nixpkgs.nixlore.dev>
References: <5200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5200#issuecomment-116218562
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arguably the distribution (that is, NixOS in our case) is responsible for maintaining this kind of consistensy of user experience.

For example, Gentoo ensures that `~/.profile` (and `~/.xprofile`) are sourced by placing [this](https://github.com/gentoo/gentoo-portage-rsync-mirror/blob/master/x11-misc/slim/files/Xsession-r3#L12) in `/usr/share/slim/Xsession`
