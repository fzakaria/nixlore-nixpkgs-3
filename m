From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Various small crossDrv fixes
Date: Thu, 13 Apr 2017 21:28:09 +0000
Message-ID: <24871.c294026386@nixpkgs.nixlore.dev>
In-Reply-To: <24871@nixpkgs.nixlore.dev>
References: <24871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24871#issuecomment-294026386
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DavidEGrayson 

> I am kind of surprised that cross-built inputs have their binaries added to the PATH. Seems like you would almost never want that, and fixing the root of that problem in another pull request would be cool.

Right this is aweful and should indeed be fixed, but would cause a mass rebuild.

@elitak
In general I have a huge number of native-hash-preserving changes to merge for cross, and then some mass rebuild ones too. It would be great to coordinate on this :). See https://github.com/obsidiansystems/nixpkgs/tree/ghc-android for the backlog of native-hash-preserving changes---good things most of those near-100 commits subsume previous ones!
