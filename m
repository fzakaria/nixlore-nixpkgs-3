From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mod_php pcre groups are broken with pcre.jit = true
Date: Sat, 11 Nov 2017 15:46:34 +0000
Message-ID: <31451.c343673819@nixpkgs.nixlore.dev>
In-Reply-To: <31451@nixpkgs.nixlore.dev>
References: <31451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31451#issuecomment-343673819
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following the suggestions in #31499, [this patch](https://gist.github.com/srhb/c01fb0117e9aee6291be147e41cb8520) indeed does fix the issue.

I am unsure whether we should prefer applying that over using our own pcre.
