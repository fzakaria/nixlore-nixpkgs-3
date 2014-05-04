From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix builder dies with SIGSEGV when installing multiple targets
Date: Sun, 04 May 2014 19:05:04 +0000
Message-ID: <2245.c42141482@nixpkgs.nixlore.dev>
In-Reply-To: <2245@nixpkgs.nixlore.dev>
References: <2245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2245#issuecomment-42141482
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This continues to happen to be daily.  It aborts even single, long builds at random times.  I've had to rebuild llvm and GHC multiple times in the past couple days in order to get the build to complete.  Maybe it is crashing while processing output from the build?
