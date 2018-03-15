From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidiabl: 0.87 -> 2017-09-26
Date: Thu, 15 Mar 2018 14:03:24 +0000
Message-ID: <37100.c373386228@nixpkgs.nixlore.dev>
In-Reply-To: <37100@nixpkgs.nixlore.dev>
References: <37100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37100#issuecomment-373386228
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, wait, I took a look at your original PR. Yeah, a _kernel_ warning isn't good at all. I'll switch to your fork.

P.S.: That's a new surprise in C for me, I would have thought extra tokens after `#endif` would either be processed correctly somehow given level of preprocessor-compiler integration or result in a parse error, not _do nothing_.
