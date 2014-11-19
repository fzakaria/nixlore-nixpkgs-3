From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing /run/opengl-driver/lib/dri/vboxvideo_dri.so
Date: Wed, 19 Nov 2014 22:32:30 +0000
Message-ID: <5051.c63726949@nixpkgs.nixlore.dev>
In-Reply-To: <5051@nixpkgs.nixlore.dev>
References: <5051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5051#issuecomment-63726949
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mechanism: when you put "virtualbox" in your drivers, kernelPackages.virtualboxGuestAdditions should get symlinked into your `/run/opengl-driver/` (among others).
