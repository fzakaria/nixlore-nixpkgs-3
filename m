From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texLive: use more system packages
Date: Mon, 05 Jan 2015 09:33:38 +0000
Message-ID: <5586.c68685243@nixpkgs.nixlore.dev>
In-Reply-To: <5586@nixpkgs.nixlore.dev>
References: <5586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5586#issuecomment-68685243
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Watching the configure script scroll by, I noticed `checking for generic libraries to build... lua52 luajit libpng gd cairo teckit`. 

I am not sure I have watched this since I have written the expression
initially. There was enough to catch for this to slip by...

I guess you are right, it should be worth it to try passing these to
TeXLive build, I hope the build wouldn't fail as a few others where 
passing NixPkgs versions doesn't always work.

Are you willing to test-run a fixed build or will you wait until I get
to running this test?
