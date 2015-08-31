From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkit: 2.8.3 -> 2.8.5
Date: Mon, 31 Aug 2015 15:11:18 +0000
Message-ID: <9540.c136401652@nixpkgs.nixlore.dev>
In-Reply-To: <9540@nixpkgs.nixlore.dev>
References: <9540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9540#issuecomment-136401652
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

failed when build `WebPageProxy.cpp.o`: no such file for `#include <gst/pbutils/install-plugins.h>`.

guix set `CPATH` for it, we should do the same or better find the real reason and report to upstream.
