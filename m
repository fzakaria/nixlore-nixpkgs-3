From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dell XPS 13 9333 touchpad doesn't work on kernel 3.18
Date: Sat, 08 Aug 2015 13:34:05 +0000
Message-ID: <9133.c128981900@nixpkgs.nixlore.dev>
In-Reply-To: <9133@nixpkgs.nixlore.dev>
References: <9133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9133#issuecomment-128981900
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In your place I'd try searching cross-distro, e.g. have you tried [this](https://bugs.launchpad.net/ubuntu/+source/linux/+bug/1296743/comments/9)? EDIT: of course, blacklisting is done in configuration.nix on NixOS; maybe the original Red Hat bug contains more useful followups.
