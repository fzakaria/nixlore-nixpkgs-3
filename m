From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: start display-manager doesn't do anything
Date: Sat, 16 Jul 2016 04:06:32 +0000
Message-ID: <5872.c233106800@nixpkgs.nixlore.dev>
In-Reply-To: <5872@nixpkgs.nixlore.dev>
References: <5872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5872#issuecomment-233106800
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to find a workaround. The trick was to add the "RemoteFX 3D Video Adapter" to the VM. Now KDE starts as expected.
