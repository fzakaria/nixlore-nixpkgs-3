From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] singular: run autoreconfHook
Date: Thu, 08 Feb 2018 10:59:50 +0000
Message-ID: <34724.c364077232@nixpkgs.nixlore.dev>
In-Reply-To: <34724@nixpkgs.nixlore.dev>
References: <34724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34724#issuecomment-364077232
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how to tell sage to use a system package. I haven't tried because most packages are patched and I think even if we could manually convert all to system packages, it wouldn't be maintainable.

I could imagine simply adding `singular` as a `buildInput` could work.

Is there a reason you want to use system singular? And does the build failure here occur when you try to build sage or the nixpkgs singular?
