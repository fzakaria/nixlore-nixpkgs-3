From: "lowfatcomputing" <lowfatcomputing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psoc-programmer: init at 2014-11-26
Date: Mon, 31 Aug 2015 19:48:37 +0000
Message-ID: <9566.c136480621@nixpkgs.nixlore.dev>
In-Reply-To: <9566@nixpkgs.nixlore.dev>
References: <9566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9566#issuecomment-136480621
X-GitHub-Login: lowfatcomputing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd be interested in feedback or alternative suggestions (if any) about the psoc-prog wrapper script I created because of the long config directory path.

I'm concerned that the name `prog` will have conflicts with other packages. I'm going to go modify `prog` later tonight to read config from a default directory unless otherwise specified on cli and rename the executable to `psoc-prog`. Upstream is inactive.
