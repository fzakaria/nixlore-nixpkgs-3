From: "dasjoe" <dasjoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: 0.6.5.2 -> 0.6.5.3
Date: Fri, 16 Oct 2015 08:27:45 +0000
Message-ID: <10407.c148651549@nixpkgs.nixlore.dev>
In-Reply-To: <10407@nixpkgs.nixlore.dev>
References: <10407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10407#issuecomment-148651549
X-GitHub-Login: dasjoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please cherry-pick this into 15.09, too.

@wkennington: how should point releases like this be handled?
ZoL's @behlendorf said @nedbass is ZoL's stable release maintainer, who
is tagging point releases "to stabilize things".
Those releases move independent from `master`, I think we should handle
them like kernel point releases and include them in the current stable.

## 

Regards,
Hajo Möller
