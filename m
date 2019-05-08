From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Avoid collisions between essential packages
Date: Wed, 08 May 2019 15:36:37 +0000
Message-ID: <61138.c490536669@nixpkgs.nixlore.dev>
In-Reply-To: <61138@nixpkgs.nixlore.dev>
References: <61138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61138#issuecomment-490536669
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> where kill and uptime come from coreutils

Note that on master kill it's actually provided by util-linux.

>  I'm assuming this PR retains this behavior?

Yes, it does. I opened this PR just to fix those annoying warnings, nothing more.
Anyway, I agree that it would make more sense for procps to override coreutils.
