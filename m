From: "spwhitt" <spwhitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg doesn't build on Darwin
Date: Thu, 26 Mar 2015 19:34:58 +0000
Message-ID: <7013.c86684986@nixpkgs.nixlore.dev>
In-Reply-To: <7013@nixpkgs.nixlore.dev>
References: <7013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7013#issuecomment-86684986
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A while back I had ffmpeg building on Darwin, but didn't get it polished enough to be comfortable pushing it out. I've been finalizing and pushing out my ffmepg fixes piecemeal yesterday and today, but in light of #6602 some additional work will clearly be necessary. The fix for the SDL problem you noted is here: https://github.com/NixOS/nixpkgs/pull/7001

I'll push the rest of what I have, and maybe take another crack at this. I'm also interested in feedback from @codyopel, because I have no idea how this null style switching thing is supposed to work.
