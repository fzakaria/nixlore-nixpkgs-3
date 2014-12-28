From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enableParallelBuilding should be enabled by default
Date: Sun, 28 Dec 2014 17:10:07 +0000
Message-ID: <5489.c68212864@nixpkgs.nixlore.dev>
In-Reply-To: <5489@nixpkgs.nixlore.dev>
References: <5489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5489#issuecomment-68212864
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we have parallel building enabled by default per-system now?

I still don't understand why don't we have three states per-package: known-good, known-bad and unknown with an option for users to treat unknown packages either way.

It's not like the parallel builds are the only source of random failures for us; and I don't see how will we find out which packages are safe to build in parallel without an option for users to experiment easily.
