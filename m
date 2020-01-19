From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] gcc: remove versions 4.9 and 5
Date: Sun, 19 Jan 2020 22:08:58 +0000
Message-ID: <77985.c576052847@nixpkgs.nixlore.dev>
In-Reply-To: <77985@nixpkgs.nixlore.dev>
References: <77985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77985#issuecomment-576052847
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know yet! It's something that I'll need to investigate. Maybe the android toolchain fork already has fixes for more recent glibcs?

* * *

EDIT: Had a cursory look, [maybe they do](https://android.googlesource.com/toolchain/gcc/+log/refs/heads/master/gcc-4.9). They at least made one glibc related fixup, another could be hidden in commit where it's not part of the summary.
