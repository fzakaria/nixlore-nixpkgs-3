From: "seagreen" <seagreen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixuser: declarative user environments
Date: Sun, 03 Sep 2017 18:13:56 +0000
Message-ID: <9250.c326821475@nixpkgs.nixlore.dev>
In-Reply-To: <9250@nixpkgs.nixlore.dev>
References: <9250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9250#issuecomment-326821475
X-GitHub-Login: seagreen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm far from a NixOS expert, but I don't know if it's a good idea to put this into Nixpkgs `master` without testing it somewhere else first. As other people in this thread have mentioned there are already tools for managing dotfiles, and we can't know if NixUP will be better at this time.

Would it be possible to build this as a separate service or as a fork of `Nixpkgs`, and only merge it into master once we know it's the clear winner over the other options?

EDIT: For instance [homemanager](https://github.com/rycee/home-manager), which is mentioned in this thread.
