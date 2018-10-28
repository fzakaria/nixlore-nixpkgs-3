From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: file 5.33 confuses ELF shared libraries as executables [was: patchelf: cannot find section .interp on Citrix Receiver after some upgrades]
Date: Sun, 28 Oct 2018 04:56:04 +0000
Message-ID: <41729.c433676519@nixpkgs.nixlore.dev>
In-Reply-To: <41729@nixpkgs.nixlore.dev>
References: <41729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41729#issuecomment-433676519
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I worked around it by using readelf to distinguish the executables and the shared objects: https://github.com/bjornfor/nixos-config/pull/3/files#diff-b355bb2b79063e75ca274f56a12552d3R313
