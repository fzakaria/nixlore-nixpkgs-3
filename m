From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati-drivers - nix store collision /lib/xorg/modules/extensions/libglx.so
Date: Sat, 24 Oct 2015 17:00:58 +0000
Message-ID: <9993.c150833927@nixpkgs.nixlore.dev>
In-Reply-To: <9993@nixpkgs.nixlore.dev>
References: <9993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9993#issuecomment-150833927
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, 6000 is high, so that seems HW-accelerated. For comparison, my notebook with nvidia 420M and proprietary driver gives around 1000 FPS on fullscreen with ~1000^2 resolution (when I disable vblank sync).
