From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: fixes extraCommands for mkRootLayer.
Date: Thu, 24 May 2018 07:02:00 +0000
Message-ID: <40947.c391610638@nixpkgs.nixlore.dev>
In-Reply-To: <40947@nixpkgs.nixlore.dev>
References: <40947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40947#issuecomment-391610638
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for you changes. There are just some minor comments.
I also think we don't have to use `unshare` for `extraCommands`.
