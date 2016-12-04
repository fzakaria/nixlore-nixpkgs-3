From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hp-setup is broken
Date: Sun, 04 Dec 2016 07:38:53 +0000
Message-ID: <20438.c264689383@nixpkgs.nixlore.dev>
In-Reply-To: <20438@nixpkgs.nixlore.dev>
References: <20438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20438#issuecomment-264689383
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  it then needs to download a plugin binary and the recommended option fails with error: GPG command not found.

Guess we need to add gpg to PATH then.

>  I tried to download the plugin manually from https://www.openprinting.org/download/printdriver/auxfiles/HP/plugins/ but that doesn't work either when I run hp-plugin (pasted below is the error I get when I try to make it use the downloaded file directly):

Nope, installers typically won't work on Nix.
