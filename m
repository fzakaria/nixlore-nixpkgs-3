From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Binaries are not stripped
Date: Sat, 07 Jan 2017 13:17:56 +0000
Message-ID: <21667.c271083339@nixpkgs.nixlore.dev>
In-Reply-To: <21667@nixpkgs.nixlore.dev>
References: <21667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21667#issuecomment-271083339
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would use `file` to inspect the elf type instead on relying on the path to check if a package is an executable or a shared library.
