From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine: 3.4 -> 3.5
Date: Wed, 04 Apr 2018 15:16:14 +0000
Message-ID: <38308.c378637637@nixpkgs.nixlore.dev>
In-Reply-To: <38308@nixpkgs.nixlore.dev>
References: <38308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38308#issuecomment-378637637
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ikervagyok I'm honestly not even sure why rustc gets rebuilt for this at all. Because the normal rustc build is succeeding. Imo trying to figure out what's wrong would be better and only disable the not working parts if we really have no idea what to do anymore. (I personally don't feel like messing with wine right now though)
