From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildBazelPackage: poison all the fixed output derivations
Date: Tue, 25 Feb 2020 14:28:25 +0000
Message-ID: <80953.c590893396@nixpkgs.nixlore.dev>
In-Reply-To: <80953@nixpkgs.nixlore.dev>
References: <80953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80953#issuecomment-590893396
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I will try to get an ancient bazel version reincarnated throughout the
> day.

Just saw the work that @mjlbach did on his fork trying to get bazel_1 to
work additionally (https://github.com/mjlbach/nixpkgs/commits/bazel_1).
I would recommend we join forces here and land multiple bazel versions
before we merge this PR.

@mjlbach: Let me know how we can collaborate on this. You changes look
good already. What is still missing?
