From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: clean up old versions of packages
Date: Tue, 02 May 2017 14:06:28 +0000
Message-ID: <25375.c298645782@nixpkgs.nixlore.dev>
In-Reply-To: <25375@nixpkgs.nixlore.dev>
References: <25375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25375#issuecomment-298645782
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh what I'll do is move (as I said elsewhere) pants to its own file and then only keep the old pathspec in there, rather than in the global package set.
