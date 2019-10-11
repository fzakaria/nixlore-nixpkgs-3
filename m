From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: 3.1.1 -> 3.2
Date: Fri, 11 Oct 2019 15:36:37 +0000
Message-ID: <70805.r300768247@nixpkgs.nixlore.dev>
In-Reply-To: <70805@nixpkgs.nixlore.dev>
References: <70805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70805#pullrequestreview-300768247
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```shell
$ nix-review pr 70805 -p x265 -p handbrake -p libheif -p ffmpeg-full -p gst_all_1.gst-plugins-bad
[...]
5 package were build:
ffmpeg-full gst_all_1.gst-plugins-bad handbrake libheif x265
```

Then I transcoded a small video from H.264 to H.265 with `handbrake` without issue.

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
