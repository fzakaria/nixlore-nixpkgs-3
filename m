From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/system-path: allow installing multilib glibc
Date: Thu, 03 Dec 2015 15:10:11 +0000
Message-ID: <11430.c161669629@nixpkgs.nixlore.dev>
In-Reply-To: <11430@nixpkgs.nixlore.dev>
References: <11430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11430#issuecomment-161669629
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, I haven't known about `mkBefore`! Well, my usecase is fairly small (I use `ldd` from time to time to determine dependencies of proprietary libraries, which can be 32-bit) so I can just endure lots of collision warnings, and that feels nicer that this patch too.
