From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pinentry-mac build is impure when it probably doesn't need to be
Date: Sat, 08 Apr 2017 03:20:02 +0000
Message-ID: <24734.c292691226@nixpkgs.nixlore.dev>
In-Reply-To: <24734@nixpkgs.nixlore.dev>
References: <24734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24734#issuecomment-292691226
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to add a definition to xcbuild/platform.nix. I don't think I've ever gotten it working but you can use this for example: 6558864bce696f556b50ce8ac46bd1ef3938b5f4. It's been a while since I've looked at it, but something didn't work right when I setup pinentry.
