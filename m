From: "mboes" <mboes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: Properly wrap Git commands that are implemented in Perl.
Date: Mon, 02 Oct 2017 21:19:21 +0000
Message-ID: <30001.c333668466@nixpkgs.nixlore.dev>
In-Reply-To: <30001@nixpkgs.nixlore.dev>
References: <30001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30001#issuecomment-333668466
X-GitHub-Login: mboes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I propose that we iterate over git-exec/ and wrap all programs with a perl shebang

I think this is a good idea. Note that this PR didn't introduce a problem that wasn't already there: the existing code is already singling out some commands to be wrapped - it's just that a few had been forgotten over time!
