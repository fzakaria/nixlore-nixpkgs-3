From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] targetcli: 2.1.fb49 -> 2.1.51
Date: Wed, 25 Sep 2019 12:42:13 +0000
Message-ID: <67749.c535003307@nixpkgs.nixlore.dev>
In-Reply-To: <67749@nixpkgs.nixlore.dev>
References: <67749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67749#issuecomment-535003307
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnAZoidberg I was also looking at `tgt`. However, it seems that this package is quite old and the recommended version is now `targetcli`, which is said to be more performant (uses the kernel space iscsi target). There might be a chance to use declarative configuration with `targetcli`: the tool stores and reads its config from a json file. Maybe that could be integrated in a nix module somehow?
