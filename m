From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-developer-bin: fix hashes
Date: Mon, 11 Jul 2016 12:06:16 +0000
Message-ID: <16860.c231715753@nixpkgs.nixlore.dev>
In-Reply-To: <16860@nixpkgs.nixlore.dev>
References: <16860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16860#issuecomment-231715753
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As URL suggests, [Firefox Developer Edition is updated almost “nightly”](https://wiki.mozilla.org/Release_Management/Release_Process#Release_timeline). So we have to use date-based URL, e.g. http://archive.mozilla.org/pub/firefox/nightly/2016/07/2016-07-11-00-40-13-mozilla-aurora/. Beta is also updated every week, so we should use date-based URL too.

Note that we should use archive.mozilla.org instead of CDN URL because it is canonical and stable URL. It is not your fault but @garbas's.

BTW, should we include the Developer Edition in Nixpkgs? @edolstra said [“Nixpkgs should contain stable releases, not daily unstable releases.”](https://github.com/NixOS/nixpkgs/pull/9995#issuecomment-142327308)
