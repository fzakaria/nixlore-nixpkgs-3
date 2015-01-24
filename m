From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: add missing libs and clean up
Date: Sat, 24 Jan 2015 14:29:49 +0000
Message-ID: <5907.c71319452@nixpkgs.nixlore.dev>
In-Reply-To: <5907@nixpkgs.nixlore.dev>
References: <5907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5907#issuecomment-71319452
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so I set `enableParallelBuilding = false`.  I also used `stdenv.lib.makeLibraryPath` instead of the equivalent code.   And I built and tested it again, just to be safe. 

Thanks for your help.
