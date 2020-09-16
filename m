From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Wed, 16 Sep 2020 03:44:59 +0000
Message-ID: <63720.c693151859@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-693151859
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, anyone following this issue might be interested in #97883, if you have concerns, questions, do ask on the PR.

If you have reasons not to follow through with the change, please voice them. Though note that at some point it is expected that the generic AArch64 image is going to be the image used for the Raspberry Pi 4B too, and this PR removes most of the differences compared to the generic AArch64 image.

This means that concerns against this change might not stop us from implementing the change. It was never considered to be a stable "API" to provide a vendor-specific image. Though I still want to hear the concerns, in case something non-obvious escaped me.
