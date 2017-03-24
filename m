From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iana-etc: 2.30 -> 20170321
Date: Fri, 24 Mar 2017 17:10:11 +0000
Message-ID: <23621.c289084099@nixpkgs.nixlore.dev>
In-Reply-To: <23621@nixpkgs.nixlore.dev>
References: <23621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23621#issuecomment-289084099
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this infrastructure be used to generate the /etc/protocols and /etc/services files which we just track directly? I know that's not the usual practice but
* they're rather tiny, around the size of many patches we keep in-tree
* even if IANA updates somewhat frequently, we probably don't need to update it more than once a year or on request ([look at the dates for the release tags for debian's netbase](https://anonscm.debian.org/cgit/users/md/netbase.git/refs/))
