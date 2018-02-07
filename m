From: "bhairavah" <bhairavah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use nix-shell from a user account
Date: Wed, 07 Feb 2018 14:45:42 +0000
Message-ID: <5712.c363790680@nixpkgs.nixlore.dev>
In-Reply-To: <5712@nixpkgs.nixlore.dev>
References: <5712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5712#issuecomment-363790680
X-GitHub-Login: bhairavah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"Could not create directory /run/user/0/nix-shell.hGlRc6". 

 ls -al /run/user
total 0
drwxr-xr-x  4 root    root     80 Jan 26 13:58 .
drwxr-xr-x 29 root    root    980 Feb  7 13:35 ..
drwx------  9 root    root    200 Feb  6 03:02 0
drwx------  6 lightdm lightdm 140 Jan 26 13:58 112

now, /run/user/0 is owned by root, and not writable, ofc. like it should be, me thinks ?
