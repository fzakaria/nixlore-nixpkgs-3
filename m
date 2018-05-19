From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: shutter: can't export screenshots
Date: Sat, 19 May 2018 12:36:20 +0000
Message-ID: <39103.c390402106@nixpkgs.nixlore.dev>
In-Reply-To: <39103@nixpkgs.nixlore.dev>
References: <39103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39103#issuecomment-390402106
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've looked at it a little bit. The fact that the message is "updating plugin info" makes me wonder if it's trying to modify some file in the Nix store. Annoyingly—or perhaps happily—it stopped happening for me, so now I can't look into it any further. :P
