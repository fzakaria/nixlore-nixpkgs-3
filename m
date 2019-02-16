From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sharp audio spikes after nix-channel update to 18.09
Date: Sat, 16 Feb 2019 19:55:34 +0000
Message-ID: <55914.c464378410@nixpkgs.nixlore.dev>
In-Reply-To: <55914@nixpkgs.nixlore.dev>
References: <55914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55914#issuecomment-464378410
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I expect the flat-volume thing is at least related: https://github.com/nixos/nixpkgs/commit/dc923b6ad15dd60f4d18e5a8e3f7f211bc0246ff#diff-dcb2fc296ed67f0f42bc163e105e7e44R246 &ndash; i.e. you might be among those wanting to configure it as "no".  Or you might consider it a mistake of the app messing with the volume, too.
