From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: file 5.33 confuses ELF shared libraries as executables [was: patchelf: cannot find section .interp on Citrix Receiver after some upgrades]
Date: Sat, 09 Jun 2018 13:57:03 +0000
Message-ID: <41729.c395971340@nixpkgs.nixlore.dev>
In-Reply-To: <41729@nixpkgs.nixlore.dev>
References: <41729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41729#issuecomment-395971340
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracked it down to https://github.com/file/file/commit/6876ebadcdf27224b3ffa9dfa4343127aa97c9b2
