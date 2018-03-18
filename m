From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CVE-2018-5146 updates (libvorbis & tremor)
Date: Sun, 18 Mar 2018 09:06:39 +0000
Message-ID: <37267.c373982917@nixpkgs.nixlore.dev>
In-Reply-To: <37267@nixpkgs.nixlore.dev>
References: <37267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37267#issuecomment-373982917
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~This breaks `SDL` build.~  Tried on master and 18.03.  I have no idea why yet.
```
make: *** No rule to make target 'build/*.lo', needed by 'build/libSDL.la'.  Stop.
```
