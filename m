From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwarf-fortress: add phoebus
Date: Tue, 12 Jan 2016 19:08:13 +0000
Message-ID: <11301.c171018290@nixpkgs.nixlore.dev>
In-Reply-To: <11301@nixpkgs.nixlore.dev>
References: <11301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11301#issuecomment-171018290
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar As far as current Dwarf Fortress maintainers, @the-kenny and myself have been the ones working on it recently, although I don't think @the-kenny pays much attention to it except to give me occasional advice now. ;-) I'll be sure to take a look.

I'll also mull over how to take the symlink approach rather than modifying what's in the package itself. I was actually trying to move away from the symlinks in the home directory, but upon exploration, now I'm not sure that's possible.
