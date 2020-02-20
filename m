From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: riot-desktop hangs on initial loading screen
Date: Thu, 20 Feb 2020 02:34:22 +0000
Message-ID: <76976.c588578686@nixpkgs.nixlore.dev>
In-Reply-To: <76976@nixpkgs.nixlore.dev>
References: <76976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76976#issuecomment-588578686
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A change was backported to 19.09 https://github.com/NixOS/nixpkgs/pull/80393 that hopefully fixed this without having to do a bunch of invasive updates. One can test with
```
$ nix run -f https://github.com/NixOS/nixpkgs/archive/483f61d1506fdb744f98acc402b94e1eb33421b8.tar.gz riot-desktop

$ riot-desktop
```
