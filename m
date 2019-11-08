From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package tests
Date: Fri, 08 Nov 2019 23:02:02 +0000
Message-ID: <27604.c552024142@nixpkgs.nixlore.dev>
In-Reply-To: <27604@nixpkgs.nixlore.dev>
References: <27604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27604#issuecomment-552024142
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think using `runCommand` in there might also work nicely.

Yes! For simple programs an entire VM test is overkill and a derivation running a few commands is enough. See for example: https://github.com/NixOS/nixpkgs/pull/72855/files#diff-7ff02ed41d58b0e67d73301d85d22a40R3
