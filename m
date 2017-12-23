From: "praduca" <praduca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox fails to start due to Qt being unable to load "xcb" platform plugin
Date: Sat, 23 Dec 2017 18:33:25 +0000
Message-ID: <24315.c353741348@nixpkgs.nixlore.dev>
In-Reply-To: <24315@nixpkgs.nixlore.dev>
References: <24315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24315#issuecomment-353741348
X-GitHub-Login: praduca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently had the same issue, and after doing the tip from @rzetterberg (nix-env -e $(nix-env -q)) on my user and VirtualBox still doesn't worked.
After a week of frustration, i tried again, this time under root, and it came back from the dead :)
This doesn't make much sense to me, because the installation under root shouldn't affect my own user (i think), but anyway, i'm pasting the uninstalled apps so someone can get some intuition on it.
 
[sheetsUninstalled.txt](https://github.com/NixOS/nixpkgs/files/1584359/sheetsUninstalled.txt)
