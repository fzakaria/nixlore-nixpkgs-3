From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VS Code: MS
Date: Sat, 09 May 2020 17:39:28 +0000
Message-ID: <87064.c626210983@nixpkgs.nixlore.dev>
In-Reply-To: <87064@nixpkgs.nixlore.dev>
References: <87064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87064#issuecomment-626210983
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thing is, this is the MS Live Share extension, proprietary from MS, updated several times per month. It would be very annoying to manage the extension from nixpkgs.

It is also almost all of the reason to run vscode instead of vscodium, so I think it would be good to make it easy for Nix users to have ms-vsls working.

Furthermore, there are several extensions that install binaries that need elf loaders, and those would be helped with a wrapper like this too.
