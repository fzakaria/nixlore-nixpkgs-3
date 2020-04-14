From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openttd: 1.10.0 -> 1.10.1
Date: Tue, 14 Apr 2020 20:01:25 +0000
Message-ID: <85245.c613652181@nixpkgs.nixlore.dev>
In-Reply-To: <85245@nixpkgs.nixlore.dev>
References: <85245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85245#issuecomment-613652181
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can only reproduce that (and that exact warning) when running it from `nix-shell --pure -p openttd`. Audio works fine for me otherwise.

SDL2 breaking audio seems weird, as it's used as a video driver only as far as I can tell. I can't find anything relevant in the PR for it either https://github.com/OpenTTD/OpenTTD/pull/7086
