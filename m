From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update packages by nixpkgs monitor
Date: Mon, 26 May 2014 17:48:35 +0000
Message-ID: <2440.c44207301@nixpkgs.nixlore.dev>
In-Reply-To: <2440@nixpkgs.nixlore.dev>
References: <2440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2440#issuecomment-44207301
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cherry-picked the gstreamer 1.2.3 -> .4 updates to release-14.04 and rebuilt my whole system + some packages that explicitly depend on gstreamer 1.x. I had no issues, so I pushed it to the stable branch.

Gstreamer 1.2.4 release notes:
http://lists.freedesktop.org/archives/gstreamer-devel/2014-April/047430.html
