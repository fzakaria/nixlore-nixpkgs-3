From: "blueberry" <blueberry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati-drivers - nix store collision /lib/xorg/modules/extensions/libglx.so
Date: Sat, 24 Oct 2015 16:12:53 +0000
Message-ID: <9993.c150830333@nixpkgs.nixlore.dev>
In-Reply-To: <9993@nixpkgs.nixlore.dev>
References: <9993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9993#issuecomment-150830333
X-GitHub-Login: blueberry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. Frame rate is 6000 FPS, but that's probably because the GPU is a recent high-end radeon. Yep, it is a software 3d then. Is there any way to activate hardware 3d? I suppose I would need to downgrade xorg-server to 1.16, and I would gladly do that, only if I could find information HOW.
