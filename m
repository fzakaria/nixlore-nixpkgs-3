From: "jpierre03" <jpierre03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Intltool refers to a broken URL
Date: Sat, 29 Oct 2016 18:33:04 +0000
Message-ID: <19487.c257107992@nixpkgs.nixlore.dev>
In-Reply-To: <19487@nixpkgs.nixlore.dev>
References: <19487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19487#issuecomment-257107992
X-GitHub-Login: jpierre03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat @copumpkin @NeQuissimus it fails again : 
https://anonscm.debian.org/viewvc/pkg-gnome/desktop/unstable/intltool/debian/patches/perl5.22-regex-fixes?revision=47258&view=co -> HTTP 404

Correct url : 
 https://anonscm.debian.org/viewvc/pkg-gnome/desktop/unstable/intltool/debian/patches/perl5.22-regex-fixes.patch?revision=47258&view=co

(".patch" added)

Here on a non-official hydra build (run sucessfully on hydra.nixos.org) : 

checked with nixpkgs revision : 6189145

![image](https://cloud.githubusercontent.com/assets/954536/19831900/a2f00d6e-9e15-11e6-92af-b2e91d8b32d6.png)
