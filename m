From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia_13 doesn't build
Date: Sun, 04 Oct 2020 06:14:46 +0000
Message-ID: <82008.c703208979@nixpkgs.nixlore.dev>
In-Reply-To: <82008@nixpkgs.nixlore.dev>
References: <82008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82008#issuecomment-703208979
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Are there any updates on getting julia to build?

If you are willing no to have the tests run automatically during the build, you can disable the check phase and the build itself works (apparently) fine. 

Many of the failing tests are known upstream to be kind of suboptimally done but happen to run on the upstream testing infrastructure fine. I think we never got completely sure if it is all of the failing tests, though.
