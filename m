From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Omit OpenGL packages from haskell-platform on OS X?
Date: Sun, 23 Dec 2012 20:59:54 +0000
Message-ID: <219.c11650528@nixpkgs.nixlore.dev>
In-Reply-To: <219@nixpkgs.nixlore.dev>
References: <219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219#issuecomment-11650528
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti No, mesa does not build either. It wants some udev things, and also I do not see why an OS X library should use Mesa when OS X has its own OpenGL stuff, in /System/Library/Frameworks/OpenGL.framework/. But maybe we should continue this discussion in #227?
