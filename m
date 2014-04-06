From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add openra, C&C RTS engine
Date: Sun, 06 Apr 2014 01:29:24 +0000
Message-ID: <2030.c39655991@nixpkgs.nixlore.dev>
In-Reply-To: <2030@nixpkgs.nixlore.dev>
References: <2030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2030#issuecomment-39655991
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know wheather this will works with proprietary driver.
IMO, in NixOS, people who use proprietary driver, (should) set `mesaSupported` to `false`, and have `libGL` in `LD_LIBRARY_PATH`.
@vcunat, any progress?
