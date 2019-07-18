From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphene-hardened-malloc: 190405.003.2019.04.01.19 -> 1
Date: Thu, 18 Jul 2019 19:03:32 +0000
Message-ID: <65021.c512945988@nixpkgs.nixlore.dev>
In-Reply-To: <65021@nixpkgs.nixlore.dev>
References: <65021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65021#issuecomment-512945988
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wherever the bug was, I wanted to make sure this library was having _an effect_, because this is exactly the sort of thing which would easily be able to fail silently and could be doing bugger all for years without anyone noticing. And that could be for any reason from mis-compilation to the wrapper shell script being installed stupidly.

I'm not quite in a position to test this right this second, so I can't say much more about the failure right now...
