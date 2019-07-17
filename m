From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: environment.memoryAllocator no longer sets LD_PRELOAD. How can it now be disabled for specific commands?
Date: Wed, 17 Jul 2019 22:34:25 +0000
Message-ID: <65000.c512593505@nixpkgs.nixlore.dev>
In-Reply-To: <65000@nixpkgs.nixlore.dev>
References: <65000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65000#issuecomment-512593505
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hardened allocators also seem to break `man` and, now, programs written in Rust (which seemed to work fine with `LD_PRELOAD=/path/to/scudo`).
