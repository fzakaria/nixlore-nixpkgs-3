From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] autoPatchelfHook: Fixes/improvements for Android SDK emulator
Date: Mon, 26 Nov 2018 01:22:58 +0000
Message-ID: <50802.c441492860@nixpkgs.nixlore.dev>
In-Reply-To: <50802@nixpkgs.nixlore.dev>
References: <50802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50802#issuecomment-441492860
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@svanderburg: Btw. regarding the ability to run `autoPatchelf` outside of the setup hook, I might do that in the near future because I have a test suite I'd like to use here but don't want to dump into `nixpkgs` right now because it includes a whole bunch of binaries I gathered from random places around the web. Putting the test suite along with `autoPatchelf` into a separate repository will then not clutter up `nixpkgs` with all those binaries. But that's something for another PR because I have limited time right now.
