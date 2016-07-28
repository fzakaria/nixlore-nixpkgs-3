From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package naming guidelines contradiction
Date: Thu, 28 Jul 2016 08:42:18 +0000
Message-ID: <12539.c235835324@nixpkgs.nixlore.dev>
In-Reply-To: <12539@nixpkgs.nixlore.dev>
References: <12539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12539#issuecomment-235835324
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The second bullet is wrong. A package should never named foo-git or foo-svn because the version control system used by upstream is an implementation detail irrelevant to downstream users. If the intent is to express that the package is an unstable variant, it should be called foo-unstable or something like that.

I agree. See PR #17331.
