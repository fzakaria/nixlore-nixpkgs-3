From: "boronine" <boronine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neko: 2.0.0 -> 2.1.0
Date: Sun, 11 Dec 2016 17:43:51 +0000
Message-ID: <21072.c266295801@nixpkgs.nixlore.dev>
In-Reply-To: <21072@nixpkgs.nixlore.dev>
References: <21072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21072#issuecomment-266295801
X-GitHub-Login: boronine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patched version passes tests! I'm guessing the error was a result of an interaction of the kernel with Neko's low-level ELF concatenation hackery. The patches swap in a more robust technique, and should become part of the next release.
