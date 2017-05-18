From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovmf: split firmware image files
Date: Thu, 18 May 2017 21:20:16 +0000
Message-ID: <25896.c302544962@nixpkgs.nixlore.dev>
In-Reply-To: <25896@nixpkgs.nixlore.dev>
References: <25896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25896#issuecomment-302544962
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've successfully built `xen{,-light}` with `withOVMF = true`, but the ovmf is not part of the resulting closure so I'm unsure about correctness there. That said, my reading of `INSTALL` suggests the original invocation was wrong to begin with.
