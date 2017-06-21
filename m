From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Mitigate Stack Clash
Date: Wed, 21 Jun 2017 19:54:33 +0000
Message-ID: <26750.c310187269@nixpkgs.nixlore.dev>
In-Reply-To: <26750@nixpkgs.nixlore.dev>
References: <26750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26750#issuecomment-310187269
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added patches to mitigate Stack Clash in the kernel, exim & glibc. This is what Debian is doing in unstable and stable. The cc-wrapper change should IMHO be tested on master first and released with 17.09.

cc @grahamc @domenkozar @globin
