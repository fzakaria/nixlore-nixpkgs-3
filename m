From: "evelant" <evelant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos as virtualbox guest does not support 3d acceleration, no more?
Date: Tue, 07 Apr 2020 14:01:50 +0000
Message-ID: <81850.c610404977@nixpkgs.nixlore.dev>
In-Reply-To: <81850@nixpkgs.nixlore.dev>
References: <81850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81850#issuecomment-610404977
X-GitHub-Login: evelant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK I've got things running smoothly using the vmware driver, VMSVGA adapter in virtualbox, and 3d acceleration enabled. I had to go to "background services" in KDE and turn off "KScreen 2" as it was messing with the desktop resizing.  This is on nixos-unstable with Virtualbox 6.1.4
