From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] autoPatchelfHook: Fixes/improvements for Android SDK emulator
Date: Mon, 26 Nov 2018 00:01:39 +0000
Message-ID: <50802.c441485998@nixpkgs.nixlore.dev>
In-Reply-To: <50802@nixpkgs.nixlore.dev>
References: <50802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50802#issuecomment-441485998
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~@svanderburg: Can you provide an output of `readelf -h -l prebuilt/linux-x86_64/lib/python2.7/config/python.o`? I tested with a bunch of object files but couldn't reproduce it.~

Never mind, got the `ndk-bundle` by myself and investigating...
