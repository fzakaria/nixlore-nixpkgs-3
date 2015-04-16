From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: numpy with openblas doesn't seem to actually use openblas
Date: Thu, 16 Apr 2015 23:30:21 +0000
Message-ID: <6772.c93861896@nixpkgs.nixlore.dev>
In-Reply-To: <6772@nixpkgs.nixlore.dev>
References: <6772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6772#issuecomment-93861896
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel it segfaults on all my CPUs, ec2, gce, and my laptop  which is i5-3230M

I think openblas does support generic builds now, see e.g. how debian do it:

http://anonscm.debian.org/cgit/debian-science/packages/openblas.git/tree/debian/rules

I'll have a look again tomorrow, it's bed time now.
