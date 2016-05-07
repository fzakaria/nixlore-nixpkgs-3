From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixuser: declarative user environments
Date: Sat, 07 May 2016 10:50:11 +0000
Message-ID: <9250.c217628399@nixpkgs.nixlore.dev>
In-Reply-To: <9250@nixpkgs.nixlore.dev>
References: <9250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9250#issuecomment-217628399
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently, I use a tool called super-user-spark (also in nixpkgs) to manage my dotfiles. It has a lot in common with other simple link-based tools for dotfile management, but what I love about it is its very simple syntax. By default, it won't overwrite files that already exist, and it can use hardlinks as well as symlinks.
> One thing I'm thinking about is maybe having nixup use SUS

There is an “official” GNU tool that does something similar, it’s called [stow](https://www.gnu.org/software/stow/stow.html).
