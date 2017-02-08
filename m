From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 3.5 bytecode caches not working
Date: Wed, 08 Feb 2017 21:13:47 +0000
Message-ID: <22569.c278463442@nixpkgs.nixlore.dev>
In-Reply-To: <22569@nixpkgs.nixlore.dev>
References: <22569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22569#issuecomment-278463442
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Funny, I was just looking at the reproducibility of Python and its packages (https://github.com/NixOS/nixpkgs/issues/22570) and how we should fix the bytecode. Now, here's another related issue.

Anyway, it would be nice if it wouldn't bother when the `.pyc` file is in `/nix/store`
