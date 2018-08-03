From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fix vlan interface bring up on boot
Date: Fri, 03 Aug 2018 17:58:25 +0000
Message-ID: <44347.c410330538@nixpkgs.nixlore.dev>
In-Reply-To: <44347@nixpkgs.nixlore.dev>
References: <44347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44347#issuecomment-410330538
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to only run that command on a condition? I'd also prefer to to have a random unexplained `|| true`, and only running it on a checked condition automatically documents it.
