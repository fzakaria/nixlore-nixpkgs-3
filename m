From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Perl package need to set DYLD_LIBRARY_PATH on OS X
Date: Fri, 17 Aug 2012 19:06:28 +0000
Message-ID: <102.c7832018@nixpkgs.nixlore.dev>
In-Reply-To: <102@nixpkgs.nixlore.dev>
References: <102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102#issuecomment-7832018
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a pretty suboptimal solution, I'd say, and doesn't solve the fact that this will bite any future Perl module whose tests depend on a shared library to run.
