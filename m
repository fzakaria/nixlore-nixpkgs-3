From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra build failure is not reproducible with sandbox (missing latex package)
Date: Fri, 02 Feb 2018 10:35:51 +0000
Message-ID: <34387.c362550174@nixpkgs.nixlore.dev>
In-Reply-To: <34387@nixpkgs.nixlore.dev>
References: <34387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34387#issuecomment-362550174
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>That would be quite the coincidence, but its definately very possible.
>Should I disable parallelism and make a new PR? I don't like using hydra
>for testing, but I don't know any other way to test this hypothesis.

Well, you could checkout the exact master revision that Hydra tried to
build and build it locally with `--option build-cores 1` just to see if
you can get the same failure locally…
