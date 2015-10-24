From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati-drivers - nix store collision /lib/xorg/modules/extensions/libglx.so
Date: Sat, 24 Oct 2015 18:04:44 +0000
Message-ID: <9993.c150838412@nixpkgs.nixlore.dev>
In-Reply-To: <9993@nixpkgs.nixlore.dev>
References: <9993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9993#issuecomment-150838412
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me glxgears takes 100% of one thread when getting those 1000 FPS. IMHO in HW rendering GPU typically does most of the work but not all. Normally when FPS aligns to monitor refresh, I'm getting practically no CPU usage. Note: `$ glxgears -info` displays some extra information; perhaps the fgl versions also give such. Also, I do play modern 3D games with this setup occasionally (via steam).
