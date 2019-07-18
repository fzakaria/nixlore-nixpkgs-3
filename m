From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: environment.memoryAllocator no longer sets LD_PRELOAD. How can it now be disabled for specific commands?
Date: Thu, 18 Jul 2019 12:24:28 +0000
Message-ID: <65000.c512793160@nixpkgs.nixlore.dev>
In-Reply-To: <65000@nixpkgs.nixlore.dev>
References: <65000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65000#issuecomment-512793160
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another point in favor of ld-so.preload is that it works for setuid binaries. I really think it's the superior solution, despite being a little inconvenient.
