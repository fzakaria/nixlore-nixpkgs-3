From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackagesNg.racer-mode: fix default value for RUST_SRC_PATH
Date: Sat, 26 Jan 2019 22:58:14 +0000
Message-ID: <54194.c457873456@nixpkgs.nixlore.dev>
In-Reply-To: <54194@nixpkgs.nixlore.dev>
References: <54194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54194#issuecomment-457873456
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this is a good idea because the closure size of racer will be a lot higher, and lots of people probably aren't using nixpkgs' rust anyways, so the source won't be accurate. Can you do a closure size measurement?
