From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pinentry-mac build is impure when it probably doesn't need to be
Date: Sat, 08 Apr 2017 03:46:22 +0000
Message-ID: <24734.c292692403@nixpkgs.nixlore.dev>
In-Reply-To: <24734@nixpkgs.nixlore.dev>
References: <24734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24734#issuecomment-292692403
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really any ideas yet. I was hoping the CLTools would contain it but it doesn't. Do you have a sense of what functionality `xcbuild` uses from `ibtool`? It seems to have a ton of subcommands and I doubt it uses all of that, right?
