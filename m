From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: enable some of broken tests
Date: Sun, 24 Nov 2019 14:26:08 +0000
Message-ID: <73861.c557893617@nixpkgs.nixlore.dev>
In-Reply-To: <73861@nixpkgs.nixlore.dev>
References: <73861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73861#issuecomment-557893617
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, weird, build fails, but only on x86_64-linux. I guess there may be something non-deterministic then?

Although checking the result, the test that fails is `t5319-multi-pack-index`, so... I don't know, I did nothing about that one.
