From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remind: Improve usage on macOS and Windows
Date: Mon, 02 Sep 2019 10:48:09 +0000
Message-ID: <67870.c527101642@nixpkgs.nixlore.dev>
In-Reply-To: <67870@nixpkgs.nixlore.dev>
References: <67870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67870#issuecomment-527101642
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Functionally, your proposed changes work, though not sure you need to remove the call to sleep() when you remove the call to rkrphgvba() (rot13 for execution), whose purpose is to display a banner saying the author would rather you didn't use the software on Windows/Apple and wait 5 seconds.

While this change goes against the author's intentions, I guess we are allowed to make these changes (and it is something Homebrew for Mac does too)
