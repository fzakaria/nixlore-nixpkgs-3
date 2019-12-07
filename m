From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: With ibus enabled, some programs take 25 seconds to start, waiting on dbus
Date: Sat, 07 Dec 2019 10:11:00 +0000
Message-ID: <75120.c562836605@nixpkgs.nixlore.dev>
In-Reply-To: <75120@nixpkgs.nixlore.dev>
References: <75120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75120#issuecomment-562836605
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I turned off all hardening and those programs are still slow to start, so I can confirm it is not the hardening. Interestingly, tagainijisho started quickly the very first time after login (run under strace), but then resumed being slow to start each time.

I will post my configuration soon if I can't figure out the cause.
