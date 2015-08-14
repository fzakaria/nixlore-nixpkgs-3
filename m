From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gstreamer-1 does not honor /etc/asound.conf; potentially breaking audio for machines with more than one sound card
Date: Fri, 14 Aug 2015 08:49:50 +0000
Message-ID: <9247.c131029734@nixpkgs.nixlore.dev>
In-Reply-To: <9247@nixpkgs.nixlore.dev>
References: <9247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9247#issuecomment-131029734
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May or not be related: I also get regular segmentation faults from the new version:

```
[NPAPI 8724] ###!!! ABORT: Aborting on channel error.: file /tmp/nix-build-firefox-40.0.drv-0/mozilla-release/ipc/glue/MessageChannel.cpp, line 1659
```
