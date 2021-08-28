From: "zicklag" <zicklag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Sat, 28 Aug 2021 19:02:03 +0000
Message-ID: <9415.c907674050@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-907674050
X-GitHub-Login: zicklag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The wrapper tool linked earlier is a pretty good solution imo.

While the wrapper tool did work well for _running_ a program, it didn't work well when I wanted to build a program of mine that I wanted to be able to run _without_ the wrapper on a non-Nix computer.

So essentially it works if you only want to use the built program yourself. Not for allowing you to make a reproducible build environment for a GL program that you can distribute to other people.
