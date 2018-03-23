From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oraclejdk: add version 10
Date: Fri, 23 Mar 2018 18:33:23 +0000
Message-ID: <37523.r106605887@nixpkgs.nixlore.dev>
In-Reply-To: <37523@nixpkgs.nixlore.dev>
References: <37523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37523#pullrequestreview-106605887
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I agree it would be nice to axe JDK 9 -- the new 6 month release schedule means we should kill it before too long, probably, and maybe even backport to 18.03... That can happen in another PR, though.

In the mean time I've tested this on my NixOS machine and it works nicely; and IMO I feel the warning about jdk9 is OK because `openjdk` is unfree anyway (so too many people won't be hurt). Merging.

Reviewed-by: thoughtpolice <thoughtpolice@users.noreply.github.com>
