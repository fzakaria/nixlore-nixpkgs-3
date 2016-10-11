From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sit interfaces: fix dependency tracking
Date: Tue, 11 Oct 2016 22:19:07 +0000
Message-ID: <19464.c253063949@nixpkgs.nixlore.dev>
In-Reply-To: <19464@nixpkgs.nixlore.dev>
References: <19464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19464#issuecomment-253063949
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 good call. your fix is better then my first fix.

But I think this version of my fix is even better :wink: , because now the empty device won't cause problems at any of the callers of `deviceDependency`. What do you think?
