From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: encrypt swap partitions by default
Date: Thu, 08 Sep 2016 22:29:10 +0000
Message-ID: <18443.c245761921@nixpkgs.nixlore.dev>
In-Reply-To: <18443@nixpkgs.nixlore.dev>
References: <18443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18443#issuecomment-245761921
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really like the option that overrides `randonEncryption` to false, but if there is a way to disable the hibernation feature, we could have an assertion that validates that either hibernation is disabled or swaps aren't encrypted?
