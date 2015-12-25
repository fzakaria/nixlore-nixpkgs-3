From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati-drivers - nix store collision /lib/xorg/modules/extensions/libglx.so
Date: Fri, 25 Dec 2015 16:36:22 +0000
Message-ID: <9993.c167249674@nixpkgs.nixlore.dev>
In-Reply-To: <9993@nixpkgs.nixlore.dev>
References: <9993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9993#issuecomment-167249674
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@heydojo: if it's included in the driver, it should get on `/run/opengl-driver/lib/xorg/modules/extensions/` which should take precedence IIRC.
