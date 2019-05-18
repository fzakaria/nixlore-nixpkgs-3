From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pulseaudio module broken on aarch64
Date: Sat, 18 May 2019 19:44:55 +0000
Message-ID: <61571.c493702344@nixpkgs.nixlore.dev>
In-Reply-To: <61571@nixpkgs.nixlore.dev>
References: <61571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61571#issuecomment-493702344
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using the latest upstream commit fixes the build. We could try to backport a patch or just use the latest commit. There are no tagged versions so it is hard to figure out which commit corresponds to the 0.0.8 release. Also, the project is abandoned, with no commits since 2011.

It seems ubuntu just builds from latest in the repo https://packages.ubuntu.com/source/eoan/aften.
