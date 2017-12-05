From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-x11 384.90 no longer compiles with linuxPackages_latest 4.14.3 on NixOS 17.09
Date: Tue, 05 Dec 2017 20:07:22 +0000
Message-ID: <32330.c349425229@nixpkgs.nixlore.dev>
In-Reply-To: <32330@nixpkgs.nixlore.dev>
References: <32330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32330#issuecomment-349425229
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should backport _major_ updates to the nvidia driver, but a minor update will probably fix the build.  As noted above, 4.14 may have more caveats for you, and I'm not confident that all fixes are backported to 17.09 branch ATM.
