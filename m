From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade default gcc to 6.x
Date: Sat, 15 Oct 2016 10:27:35 +0000
Message-ID: <19456.c253975811@nixpkgs.nixlore.dev>
In-Reply-To: <19456@nixpkgs.nixlore.dev>
References: <19456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19456#issuecomment-253975811
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a new problem with `-isystem`: https://lists.fedoraproject.org/archives/list/devel@lists.fedoraproject.org/thread/Q5SWCUUMWQ4EMS7CU2CBOZHV3WZYOOTT/

On Hydra it currently shows up with [openjdk](http://hydra.nixos.org/build/42228686/nixlog/36/raw) but I've already seen another instance (EDIT: qt5.qtbase and qt4 are important instances).
