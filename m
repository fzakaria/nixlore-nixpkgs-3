From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Switch default linux package to the new LTS, 4.19
Date: Wed, 26 Dec 2018 03:48:24 +0000
Message-ID: <52863.c449898173@nixpkgs.nixlore.dev>
In-Reply-To: <52863@nixpkgs.nixlore.dev>
References: <52863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52863#issuecomment-449898173
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill I'm confused, it looks like kernel headers aren't always updated in step; is it something that we need to review so that they're updated with kernel updates? While the default kernel was at 4.14, it got updated, but not for every kernel version in-between.

cc @NeQuissimus
