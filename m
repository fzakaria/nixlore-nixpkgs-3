From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki: upgrade to latest release
Date: Tue, 21 Jul 2020 19:06:07 +0000
Message-ID: <78449.c662050927@nixpkgs.nixlore.dev>
In-Reply-To: <78449@nixpkgs.nixlore.dev>
References: <78449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78449#issuecomment-662050927
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been making progress writing a derivation for their new Rust stuff yesterday but am now stuck with a rogue build script trying to access things outside the sandbox.

Highly WIP progress so far: https://github.com/Atemu/nixpkgs/tree/anki-update
