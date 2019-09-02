From: "sorbits" <sorbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remind: Improve usage on macOS and Windows
Date: Mon, 02 Sep 2019 11:55:43 +0000
Message-ID: <67870.c527120491@nixpkgs.nixlore.dev>
In-Reply-To: <67870@nixpkgs.nixlore.dev>
References: <67870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67870#issuecomment-527120491
X-GitHub-Login: sorbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> […] not sure you need to remove the call to sleep() when you remove the call to rkrphgvba() […]

You are correct, I have updated the patch.

> While this change goes against the author's intentions, I guess we are allowed to make these changes (and it is something Homebrew for Mac does too)

I was hesitant about this PR, but `remind` is not useful on macOS nor Windows without it, and the freedom the author wish to protect, is exactly the freedom that grants us the right to use their unencumbered software on a platform of our choosing.

Ideally though, the author would have made an option or environment variable to suppress the banner and delay, then there would be no need for this patch, and their message would reach a wider audience.
