From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add MAINTAINERS file + associated policy / tools
Date: Thu, 07 Sep 2017 13:08:52 +0000
Message-ID: <13602.c327793933@nixpkgs.nixlore.dev>
In-Reply-To: <13602@nixpkgs.nixlore.dev>
References: <13602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13602#issuecomment-327793933
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think there would be the downside that the feature can only be used if we disallow direct pushing

My experience from "allow direct pushing" is "I can do this, I know my code works" ... except when it doesn't. So I'd opt for disallowing direct pushing everywhere, even for security patches (for example, I cannot push to master in my own projects, where I even work alone on the codebase - just because "My code always works" does simply not exist).

But that's just my 2ct.
