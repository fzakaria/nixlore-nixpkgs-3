From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Qt4: Fix Darwin build
Date: Fri, 20 Oct 2017 16:09:14 +0000
Message-ID: <30238.c338251151@nixpkgs.nixlore.dev>
In-Reply-To: <30238@nixpkgs.nixlore.dev>
References: <30238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30238#issuecomment-338251151
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I may need to add fix-darwin-frameworks as a build step to fix potential cf issues. 
Currently experiencing problems with pyqt4 segfaulting since qt / python use different cfs since the `fixDarwinFrameworks` hook only seems to operate on .dylib not contents of  .framework~~

Turns out to just be a configuration issue on my end.
