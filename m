From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.wireguard: 0.0.20200121 -> 0.0.20200128
Date: Wed, 29 Jan 2020 15:53:57 +0000
Message-ID: <78726.c579824031@nixpkgs.nixlore.dev>
In-Reply-To: <78726@nixpkgs.nixlore.dev>
References: <78726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78726#issuecomment-579824031
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I guess I misunderstood you. The thing is, we usually backport wireguard versions and I'm not a big fan of skipping versions in that case in general as this means that whoever needs to backport the next version, gets to resolve a merge-conflict.
