From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add the Pharo language and IDE package
Date: Tue, 05 Aug 2014 14:22:16 +0000
Message-ID: <3471.c51203962@nixpkgs.nixlore.dev>
In-Reply-To: <3471@nixpkgs.nixlore.dev>
References: <3471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3471#issuecomment-51203962
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra thank you. I fixed the package.

I also followed ewemoa advice to put `bin/`, `lib/` and `share/` at the top level and not under a `usr/` prefix.
