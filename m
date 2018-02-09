From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squashfuse: init at 0.1.101
Date: Fri, 09 Feb 2018 21:40:10 +0000
Message-ID: <34663.c364576677@nixpkgs.nixlore.dev>
In-Reply-To: <34663@nixpkgs.nixlore.dev>
References: <34663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34663#issuecomment-364576677
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I felt like just merging it and ignoring my comments was a bit … strange?

It was not really an optional improvement, since handling `null` everywhere is not exactly good or solid style for optional flags.
Also, there were unused functions and semi-optimal stuff, see my comments.

I’m definitely in favor of reverting & revising this PR.
