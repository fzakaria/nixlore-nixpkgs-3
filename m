From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Make `shellInit` option and friends follow documentation
Date: Sat, 01 Feb 2014 14:31:20 +0000
Message-ID: <1609.c33873033@nixpkgs.nixlore.dev>
In-Reply-To: <1609@nixpkgs.nixlore.dev>
References: <1609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1609#issuecomment-33873033
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes actually don't make sense. The effect of `shellInit` is achieved in Bash by having `/etc/bashrc` source `/etc/profile`. I didn't realize that's what NixOS was doing because it's rather a strange thing to do. The correct thing to do is in #1656.
