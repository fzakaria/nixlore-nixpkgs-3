From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine: WIP make "unsafe" GStreamer plugins non-default
Date: Mon, 26 Mar 2018 09:17:06 +0000
Message-ID: <37292.c376100315@nixpkgs.nixlore.dev>
In-Reply-To: <37292@nixpkgs.nixlore.dev>
References: <37292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37292#issuecomment-376100315
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugly codecs are usually ones that are patented. From [GStreamer docs](https://gstreamer.freedesktop.org/documentation/splitup.html):

> gst-plugins-ugly
> a set of plug-ins that have good quality and correct functionality, but distributing them might  pose problems. The license on either the plug-ins or the supporting libraries might not be how we'd like. The code might be widely known to present patent problems.
>
> * Distributors should check if they want/can ship these plug-ins
> * People writing elements should base their code on these elements

For the list, see: https://github.com/GStreamer/gst-plugins-ugly/tree/master/ext
