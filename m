From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git annex assistant should probably have lsof as a dependency
Date: Sun, 20 Dec 2015 10:59:06 +0000
Message-ID: <11824.c166109943@nixpkgs.nixlore.dev>
In-Reply-To: <11824@nixpkgs.nixlore.dev>
References: <11824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11824#issuecomment-166109943
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's fine to have it as an optional dependency, especially considering that `git-annex` provides such a clear error message.
