From: "dwarfmaster" <dwarfmaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yadm: init at 1.04
Date: Sat, 06 Aug 2016 22:05:59 +0000
Message-ID: <17247.c238051407@nixpkgs.nixlore.dev>
In-Reply-To: <17247@nixpkgs.nixlore.dev>
References: <17247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17247#issuecomment-238051407
X-GitHub-Login: dwarfmaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New version using `fetchFromGitHub`. I still do not understand how to specify git as a runtime dependencie however : as it is a shell script, nix won't be able to detect it.
