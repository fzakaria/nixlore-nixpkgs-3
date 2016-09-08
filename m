From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: encrypt swap partitions by default
Date: Thu, 08 Sep 2016 19:05:40 +0000
Message-ID: <18443.c245705629@nixpkgs.nixlore.dev>
In-Reply-To: <18443@nixpkgs.nixlore.dev>
References: <18443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18443#issuecomment-245705629
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Preserving the hibernation feature for the (I suspect) small subset of users that use it would be nice and I'd certainly be happy to see improvements that make this work (I don't use it myself so can't really work on that).

However, I don't think it should come in the way of what I believe is an important security improvement.

Until the feature that enables hibernation users to use encrypted swap spaces, they'll have to decide whether they'd rather take the security risk or if they need the feature more in which case they can toggle `randomEncryption` to `false`.
