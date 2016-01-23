From: "zohl" <zohl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add ChromiumOS kernels
Date: Sat, 23 Jan 2016 10:12:32 +0000
Message-ID: <12309.c174168269@nixpkgs.nixlore.dev>
In-Reply-To: <12309@nixpkgs.nixlore.dev>
References: <12309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12309#issuecomment-174168269
X-GitHub-Login: zohl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to build the latest Raphael's version of kernel, still no success. Though I managed to deal with the missing drive error (just mounted it after initrd did the job), the system is less stable than the one based on ChromiumOS kernel.

Playing with kernel config I get different hardware working, so I'll keep on trying to make it work.
As for now, I think 3.14 kernel is better choice.
