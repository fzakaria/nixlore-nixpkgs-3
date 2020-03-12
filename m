From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rust-analyzer: init at unstable-2020-03-09
Date: Thu, 12 Mar 2020 15:18:41 +0000
Message-ID: <77752.c598246193@nixpkgs.nixlore.dev>
In-Reply-To: <77752@nixpkgs.nixlore.dev>
References: <77752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77752#issuecomment-598246193
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  So you think we should keep lock files?
> Well, I have no idea about how to avoid nixpkgs growing too fast.

Yes. There's no shortage of space in nixpkgs, but there's a severe shortage of pure, reproducible package builds in the world :)
