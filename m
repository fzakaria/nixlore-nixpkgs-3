From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mynewt-newt: 1.3.0 -> 1.7.0, use buildGoModule
Date: Sun, 12 Jan 2020 13:14:23 +0000
Message-ID: <77516.c573414241@nixpkgs.nixlore.dev>
In-Reply-To: <77516@nixpkgs.nixlore.dev>
References: <77516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77516#issuecomment-573414241
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to cherry pick an additional commit for the fix to apply cleanly. Having done that, it builds and seems to work. I tried
1. Removing my existing mynewt installation
2. Switching to the 1.3.0 version of the package and running `newt install`
3. Switching to the patched 1.7.0 version of the package and running `newt upgrade`
It seems to have worked ok, where the unpatched version failed.
