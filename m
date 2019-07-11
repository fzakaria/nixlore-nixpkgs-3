From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: file 5.33 confuses ELF shared libraries as executables [was: patchelf: cannot find section .interp on Citrix Receiver after some upgrades]
Date: Thu, 11 Jul 2019 03:44:55 +0000
Message-ID: <41729.c510317338@nixpkgs.nixlore.dev>
In-Reply-To: <41729@nixpkgs.nixlore.dev>
References: <41729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41729#issuecomment-510317338
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@obadz not anymore.  I was misusing the package and I thought that the `.so`s under lib needed patching.  I eventually figured it out.  Thanks for circling back though.  Confirmed "wtf why am I dumb."
