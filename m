From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow-tensorboard: 1.14.0 -> 2.0.0
Date: Sun, 17 Nov 2019 16:29:31 +0000
Message-ID: <71890.c554762623@nixpkgs.nixlore.dev>
In-Reply-To: <71890@nixpkgs.nixlore.dev>
References: <71890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71890#issuecomment-554762623
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the tensorflow2 bump has been pretty disruptive, and most libraries still are only compatible with 1.*.

I think it will be a good while before we can transition to tensorflow 2, and the nature of python packages disallows us from really having more than 1 version of a package at a time
