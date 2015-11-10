From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: ffmpeg build failure
Date: Tue, 10 Nov 2015 17:00:45 +0000
Message-ID: <10827.c155486792@nixpkgs.nixlore.dev>
In-Reply-To: <10827@nixpkgs.nixlore.dev>
References: <10827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10827#issuecomment-155486792
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have the unstable channel on OS X 10.9.5 (64-bit) and get the same error as @zimbatm and @benmont.
```
osxplay.c:47:10: fatal error: 'CoreServices/CoreServices.h' file not found
#include <CoreServices/CoreServices.h>
         ^
1 error generated.
Makefile:365: recipe for target 'osxplay.o' failed
```
