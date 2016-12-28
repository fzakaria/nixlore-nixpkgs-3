From: "dpaetzel" <dpaetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urlscan: replace input 'isPy35' with 'pythonOlder'
Date: Wed, 28 Dec 2016 14:43:44 +0000
Message-ID: <21461.c269486042@nixpkgs.nixlore.dev>
In-Reply-To: <21461@nixpkgs.nixlore.dev>
References: <21461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21461#issuecomment-269486042
X-GitHub-Login: dpaetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks fine to me; fixes a mistake I made.  Probably results in a merge conflict because of [842a3010e1](https://github.com/NixOS/nixpkgs/commit/842a3010e1593db3a8172117fddb7315eaaa0a74) fixing the same mistake but without removing the (now unused) isPy35 input?  I can't investigate further right now but hope to get to it later.
