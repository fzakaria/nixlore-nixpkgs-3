From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] add gstreamer 1.2.1
Date: Thu, 02 Jan 2014 11:21:43 +0000
Message-ID: <1403.c31447394@nixpkgs.nixlore.dev>
In-Reply-To: <1403@nixpkgs.nixlore.dev>
References: <1403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1403#issuecomment-31447394
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gstreamer-libav` in this pull request does not use `orc` and no longer contains the possibility to use a system copy of libav (`--with-system-libav`). Our current `gstreamer-ffmpeg` default is to use the system-installed one but to optionally use an internal copy. I would like to keep it that way. I tested `gstreamer-libav-1.0.10` against our `libav-9.9` some time ago and this worked fine. I did not make a pull request out of it back then, because I found almost no software built with gstreamer 1.x
