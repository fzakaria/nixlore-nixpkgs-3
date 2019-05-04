From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gstreamer-1.16.0
Date: Sat, 04 May 2019 01:38:45 +0000
Message-ID: <54398.c489283416@nixpkgs.nixlore.dev>
In-Reply-To: <54398@nixpkgs.nixlore.dev>
References: <54398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54398#issuecomment-489283416
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Dependency changes described in [release notes](https://gstreamer.freedesktop.org/releases/1.16/) do not affect us.

Thanks for checking!

> What is up with ffmpeg?

I've updated `gst-libav` (which is the ffmpeg binding, right?) in this PR as one of the many gst packages, and it builds successfully.

> And do we care about the rust bindings?

To my knowledge they aren't packaged in nixpkgs yet.

I'll leave that to somebody else, as I have no experience with packaging Rust for nixpkgs, and care mainly about the update to 1.16 and the improved meson build system I've added in this PR.
