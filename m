From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspberrypifw: 1.20171029 -> 1.20180328
Date: Wed, 04 Apr 2018 11:05:22 +0000
Message-ID: <38400.c378562919@nixpkgs.nixlore.dev>
In-Reply-To: <38400@nixpkgs.nixlore.dev>
References: <38400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38400#issuecomment-378562919
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg ohh nice, did not know that! Maybe we should then drop the stuff in `hardfp/opt/vc` in the firmware package. And `raspberry-tools` should maybe be split up into `tools` and `libs`. I wanted to compile `https://github.com/thaytan/gst-rpicamsrc` and that requires the `libmmal` and other stuff from the raspberry pi libraries. However, I did not know that the `raspberry-tools` contains these libraries.
