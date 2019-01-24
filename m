From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/70] [Staging] xorg: updates and cleanup
Date: Thu, 24 Jan 2019 22:12:52 +0000
Message-ID: <53127.c457377862@nixpkgs.nixlore.dev>
In-Reply-To: <53127@nixpkgs.nixlore.dev>
References: <53127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53127#issuecomment-457377862
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly, citrix_receiver aka wfica is broken by `xorg/xorgserver: 1.19.6 -> 1.20.3` (b981b8e0fef) as documented https://discussions.citrix.com/topic/395450-unusable-after-upgrade-to-xorg-v120/

Not suggesting we revert, just posting this here for those who might care.

Cc @Ma27 @a1russell @volth @FRidh @jensbin @7c6f434c @neilmayhew @veprbl

(Were these commits rebased btw? Looks like their hashes in master are ≠ from here)
