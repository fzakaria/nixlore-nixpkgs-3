From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent kerberos changes do not work on Darwin
Date: Wed, 31 Dec 2014 20:16:22 +0000
Message-ID: <5512.c68466655@nixpkgs.nixlore.dev>
In-Reply-To: <5512@nixpkgs.nixlore.dev>
References: <5512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5512#issuecomment-68466655
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is mig on the system at all? I was reading around and it seems like it
should be included when you install xcode. I don't know what the state of
affairs is in the Darwin stden, but shouldn't this already be included?
Maybe it was removed in Yosemite? At any rate, we could make it so that
kerberos is null for Darwin.
On Dec 31, 2014 11:28 AM, "John Wiegley" notifications@github.com wrote:

> @wkennington https://github.com/wkennington Building with mig fails
> because it wants to pull in a huge number of derivations that will never
> build on Darwin (for example, stdenv-linux-boot.drv).
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/5512#issuecomment-68452188.
