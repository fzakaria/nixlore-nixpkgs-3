From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Additional travis checks
Date: Tue, 03 May 2016 13:44:14 +0000
Message-ID: <15118.c216531526@nixpkgs.nixlore.dev>
In-Reply-To: <15118@nixpkgs.nixlore.dev>
References: <15118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15118#issuecomment-216531526
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my fork, the whole thing takes 6 minutes, the log output from building the nixos manual is 12 lines. Building the system generates a _lot_ of output, though. I'll see about adding some conditionals, but that won't be a priority for me, so might never happen.

@domenkozar Is it possible to do caching for our travis builds?
