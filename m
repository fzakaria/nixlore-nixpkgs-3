From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecl: Use boehmgc
Date: Mon, 23 Apr 2018 23:42:10 +0000
Message-ID: <39391.c383756599@nixpkgs.nixlore.dev>
In-Reply-To: <39391@nixpkgs.nixlore.dev>
References: <39391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39391#issuecomment-383756599
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I did manage to disable individual tests (I think). There's no guarantee that I've disabled all potential transient failures, but I guess we'll know when more come up.

Should I just add that to this PR or create a new one? It doesn't really have that much to do with this one when I think about it.

> I wonder if right now my buildbox is the only one online

I thought `ofBorg` had dedicated servers?
