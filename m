From: "mjhoy" <mjhoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: build fails for apple core services framework
Date: Wed, 14 Oct 2015 12:36:17 +0000
Message-ID: <9002.c148036313@nixpkgs.nixlore.dev>
In-Reply-To: <9002@nixpkgs.nixlore.dev>
References: <9002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9002#issuecomment-148036313
X-GitHub-Login: mjhoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm. i'm not quite sure how to figure that out? my xcode version is 6.2, but that was updated more recently -- it was definitely reinstalling the command line tools that fixed my issue.

```
$ xcodebuild -version
Xcode 6.2
Build version 6C131e

$ gcc --version
Configured with: --prefix=/Applications/Xcode.app/Contents/Developer/usr --with-gxx-include-dir=/usr/include/c++/4.2.1
Apple LLVM version 6.0 (clang-600.0.57) (based on LLVM 3.5svn)
Target: x86_64-apple-darwin13.4.0
Thread model: posix
```
