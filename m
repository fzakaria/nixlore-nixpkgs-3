From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] phonon-gstreamer-backend: Hardcode GStreamer plugin paths
Date: Fri, 10 Mar 2017 14:01:58 +0000
Message-ID: <23504.c285676015@nixpkgs.nixlore.dev>
In-Reply-To: <23504@nixpkgs.nixlore.dev>
References: <23504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23504#issuecomment-285676015
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I split the difference by using the pre-processor and `NIX_CFLAGS_COMPILE`. I am averse to inlining patches because it makes maintenance more difficult: eventually someone will need to update this patch, and that's a bit of a pain if it's inline.
