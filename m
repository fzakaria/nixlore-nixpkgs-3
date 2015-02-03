From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] New darwin stdenv
Date: Tue, 03 Feb 2015 23:20:49 +0000
Message-ID: <6131.c72757926@nixpkgs.nixlore.dev>
In-Reply-To: <6131@nixpkgs.nixlore.dev>
References: <6131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6131#issuecomment-72757926
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, but most of what I was talking about on the ML wasn't too specific to
pure-darwin. I was thinking we'd do a simple easy-to-review PR for clang,
another for cc-wrapper, another with the stdenv (even joelteon/master's),
another with libiconvOrNull, etc.

Goal to minimize cognitive load/context-switching from reviewers. From what
I can see on phone, you already separated out the commits, I was just
thinking of the taking it further and separating out the PRs. If reviewers
are fine with it, I am too, of course :)

On Tuesday, February 3, 2015, Eric Seidel notifications@github.com wrote:

> @copumpkin https://github.com/copumpkin this is just the stdenv that
> we've had in joelteon/master for a while. I just want nixpkgs/master to be
> usable on darwin while we finish up pure-darwin.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/6131#issuecomment-72757347.
