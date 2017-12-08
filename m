From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Erlang CVE-2017-1000385 erlangR{18,19,20}
Date: Fri, 08 Dec 2017 11:34:31 +0000
Message-ID: <32443.c350242678@nixpkgs.nixlore.dev>
In-Reply-To: <32443@nixpkgs.nixlore.dev>
References: <32443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32443#issuecomment-350242678
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So apparently `couchdb` still depends on R17. According to their documentation (for the version that we ship in unstable) it is fine with <=R19: http://docs.couchdb.org/en/2.1.1/install/unix.html#dependencies

I could probably just bump that as well... It seems to move out of scope for this PR tho..
