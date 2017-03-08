From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networking/bonds: fix examples
Date: Wed, 08 Mar 2017 12:38:08 +0000
Message-ID: <23555.c285030012@nixpkgs.nixlore.dev>
In-Reply-To: <23555@nixpkgs.nixlore.dev>
References: <23555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23555#issuecomment-285030012
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bonding options weren't backported to 16.09 IIRC, so only 17.03.

@Profpatsch You can just `cherry-pick -x` the commit from master.
