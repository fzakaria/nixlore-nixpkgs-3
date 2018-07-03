From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] murmur service: prevent silent launch failure by waiting until network is available
Date: Tue, 03 Jul 2018 15:34:00 +0000
Message-ID: <42860.c402199412@nixpkgs.nixlore.dev>
In-Reply-To: <42860@nixpkgs.nixlore.dev>
References: <42860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42860#issuecomment-402199412
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While `network-online.target` doesn't *actually* guarantee that the network is up, it's better than `network.target` for sure.
