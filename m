From: "DemiMarie" <DemiMarie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build Android tools from source (adb, SDK, Android Studio, etc.)
Date: Sun, 15 Jun 2025 19:55:46 +0000
Message-ID: <75603.c2974664831@nixpkgs.nixlore.dev>
In-Reply-To: <75603@nixpkgs.nixlore.dev>
References: <75603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75603#issuecomment-2974664831
X-GitHub-Login: DemiMarie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Would checking out all of AOSP be acceptable in nixpkgs?
> 
> There is a limit on the size of source tarballs (a few gigabytes), if AOSP is below that limit it is acceptable.

AOSP is going to be in the tens of gigabytes for a full checkout.  I'm not sure how much that shrinks if the git history is removed, but I also don't know if there is any tooling for that.

Would it be possible to special-case AOSP and build it on a dedicated VM with enough disk space and memory for the job?
