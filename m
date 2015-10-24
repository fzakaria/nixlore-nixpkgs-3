From: "blueberry" <blueberry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati-drivers - nix store collision /lib/xorg/modules/extensions/libglx.so
Date: Sat, 24 Oct 2015 14:42:25 +0000
Message-ID: <9993.c150823689@nixpkgs.nixlore.dev>
In-Reply-To: <9993@nixpkgs.nixlore.dev>
References: <9993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9993#issuecomment-150823689
X-GitHub-Login: blueberry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the tip. fglrxinfo output seems to be normal, but does not seem to provide information on whether 3d hardware rendering is being used.

When I try fgl_glxinfo, CPU usage is 96%, so I guess ati_unfree works for 2d, but 3d is inactive?
