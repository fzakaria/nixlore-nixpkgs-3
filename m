From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/slim: remove
Date: Fri, 15 Nov 2019 15:51:32 +0000
Message-ID: <73251.c554414282@nixpkgs.nixlore.dev>
In-Reply-To: <73251@nixpkgs.nixlore.dev>
References: <73251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73251#issuecomment-554414282
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's mostly what I had to say about this
* https://logs.nix.samueldr.com/nixos-chat/2019-11-12#2776524; (and comments after and before)

most of the discussion happened in nixos-chat.

Bottom line is unmaintained software just doesn't belong in nixpkgs, and if people rely on software that's unmaintained in nixpkgs we already have an issue. In this kind of situation we usually have to do one of two things:
1. Search for a maintainer or someone willing to step up to maintain its integration in NixOS
IMHO, we're way past that point and many years.

2. Remove SLIM
We'd be kidding ourselves presenting like we can keep up integration with it its current state.

No one anywhere has stepped up to actually maintain it, though perhaps @cleverca22 has something in mind. But at that point you might as well start from scratch and make a display-manager.

Now someone could easily add this module and package to NUR and keep using it, but it doesn't change the fact that we can't support it.
