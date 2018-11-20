From: "winfinit" <winfinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC on MacOSX Yosemite can't include <math.h> because it lives in /usr/include, which isn't searched
Date: Tue, 20 Nov 2018 16:21:36 +0000
Message-ID: <6390.c440333842@nixpkgs.nixlore.dev>
In-Reply-To: <6390@nixpkgs.nixlore.dev>
References: <6390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6390#issuecomment-440333842
X-GitHub-Login: winfinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to get /usr/include on OSX, one should how install additional package: /Library/Developer/CommandLineTools/Packages/macOS_SDK_headers_for_macOS_10.14.pkg

similar and related issue was posted here: https://forums.developer.apple.com/thread/104296

and release notes: https://developer.apple.com/documentation/xcode_release_notes/xcode_10_release_notes
