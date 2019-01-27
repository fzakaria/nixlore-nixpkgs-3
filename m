From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building Firefox overlay fails on 18.09
Date: Sun, 27 Jan 2019 20:02:47 +0000
Message-ID: <54714.c457949335@nixpkgs.nixlore.dev>
In-Reply-To: <54714@nixpkgs.nixlore.dev>
References: <54714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54714#issuecomment-457949335
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If that is the case, I have no idea how the gcc is leaking into the overlay.
The overlay code introduces no new compiler directives or as any demand for a compiler except for compiling Firefox, which is not altered.

That being said, I'd happily take any pointer on how to debug this.
