From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make cross-compiling with the crossSystem argument work
Date: Wed, 07 Sep 2016 19:30:01 +0000
Message-ID: <18386.c245390605@nixpkgs.nixlore.dev>
In-Reply-To: <18386@nixpkgs.nixlore.dev>
References: <18386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18386#issuecomment-245390605
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DavidEGrayson I like the first two commits and the tests, for sure. I think the 3rd commit may be better addressed in by adding a stage to the cross stdenv like in my PR, and using `overrideNativeDeps`, but I'm still thinking about it. That part of my PR should be relatively orthogonal to the rest and able to be cherry picked.
