From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: isArm -> isAarch32
Date: Wed, 04 Apr 2018 21:29:19 +0000
Message-ID: <37401.c378751356@nixpkgs.nixlore.dev>
In-Reply-To: <37401@nixpkgs.nixlore.dev>
References: <37401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37401#issuecomment-378751356
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg this PR *get's rid* of `isArm` altogether; there is no conflict with other distros and tools. I agree `isArm` is confusing if it means `Aarch64` too, the problem is it is also confusing if it doesn't. Removing it removes the confusion, does it not?
