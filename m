From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stdenv: perform checks only when evaluating .drv and .out
Date: Sun, 07 Jan 2018 17:43:16 +0000
Message-ID: <33057.c355839138@nixpkgs.nixlore.dev>
In-Reply-To: <33057@nixpkgs.nixlore.dev>
References: <33057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33057#issuecomment-355839138
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry for my lack of time/energy.  In the current PR states, I fail to see a difference in behavior from #22277, except for the addition of `meta.name` (a small change).  Am I missing something?  If not, the other PR seems much simpler (we could pick `meta.name`).  _I also have some WIP on performance, but that would apply to either PR, perhaps with some modifications._
