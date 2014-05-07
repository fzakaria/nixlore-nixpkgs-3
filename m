From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow Git-annex to build, using fsnotify, on Darwin
Date: Wed, 07 May 2014 17:37:20 +0000
Message-ID: <2519.c42458235@nixpkgs.nixlore.dev>
In-Reply-To: <2519@nixpkgs.nixlore.dev>
References: <2519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2519#issuecomment-42458235
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example, I see the flag defined for WebDAV in `git-annex.cabal`, and the changes that enabling it will cause.  But where is the logic to determine that it should be enabled even if not specified on the command-line?  Is it based on available libraries in the build-depends setting?
