From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python memory_profiler: 0.27 -> 0.39
Date: Sat, 21 Nov 2015 13:16:29 +0000
Message-ID: <11148.c158639504@nixpkgs.nixlore.dev>
In-Reply-To: <11148@nixpkgs.nixlore.dev>
References: <11148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11148#issuecomment-158639504
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`licenses.bsd` doesn't exist, causing an evaluation error. We have various variants in there.
