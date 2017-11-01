From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Asymptote runtime problem in "three" module
Date: Wed, 01 Nov 2017 17:11:21 +0000
Message-ID: <31097.c341172533@nixpkgs.nixlore.dev>
In-Reply-To: <31097@nixpkgs.nixlore.dev>
References: <31097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31097#issuecomment-341172533
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

…but you install asymptote form NixOS channel anyway, so Nixpkgs version
shouldn't matter.

(and I could not reproduce the issue as reported with exact same store
path for `asymptote`)

Maybe run `asy -vvvv test.asy` and post the output?
