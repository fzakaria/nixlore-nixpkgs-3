From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running nix on OS X 10.10 (Yosemite)
Date: Tue, 03 Jun 2014 08:43:51 +0000
Message-ID: <2812.c44938803@nixpkgs.nixlore.dev>
In-Reply-To: <2812@nixpkgs.nixlore.dev>
References: <2812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2812#issuecomment-44938803
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there
no  /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MACOSX10.10.sdk
?

On Tue, Jun 3, 2014 at 7:57 AM, lovek323 notifications@github.com wrote:

> I'm not sure where to put this documentation, but I was having trouble
> building things on the new OS X 10.10 developer preview. I was able to
> solve this by running the following:
> 
> sudo ln -s /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MACOSX10.9.sdk/usr/include /usr/include
> sudo ln -s /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MACOSX10.9.sdk/usr/lib/crt1.\* /usr/lib/
> 
> Just thought I'd share this in case anyone else was having problems.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/2812.
