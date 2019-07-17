From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: environment.memoryAllocator no longer sets LD_PRELOAD. How can it now be disabled for specific commands?
Date: Wed, 17 Jul 2019 20:39:28 +0000
Message-ID: <65000.c512559631@nixpkgs.nixlore.dev>
In-Reply-To: <65000@nixpkgs.nixlore.dev>
References: <65000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65000#issuecomment-512559631
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example, I would run `LD_PRELOAD= inkscape` and `LD_PRELOAD= gimp` because `scudo` (and `graphene-hardened`) seemed to prevent these graphical applications from working acceptably (with `scudo`, they crash frequently, including whenever I tried to use a file-picker dialog, and I think it was worse with `graphene-hardened`).
