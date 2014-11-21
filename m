From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Wayland Support
Date: Fri, 21 Nov 2014 11:58:31 +0000
Message-ID: <5071.c63960904@nixpkgs.nixlore.dev>
In-Reply-To: <5071@nixpkgs.nixlore.dev>
References: <5071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5071#issuecomment-63960904
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC gtk3 supports wayland natively, so I presume most gtk3 apps should just work out of the box. The whole gnome3 stack should be a low-hanging fruit (because upstream supports it). The WMs you listed are packaged, only they may need some (X)wayland tweaks.
