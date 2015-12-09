From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gstreamer 1.4 -> 1.6 and pitivi 0.94 -> 0.95
Date: Wed, 09 Dec 2015 19:12:03 +0000
Message-ID: <11491.c163360805@nixpkgs.nixlore.dev>
In-Reply-To: <11491@nixpkgs.nixlore.dev>
References: <11491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11491#issuecomment-163360805
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would anyone mind trying to reproduce this? I got thiblahute in pitivi IRC channel to reproduce it (so it's not just my system), but the question is whether this is significant enough to hold off the gstreamer upgrade.

This issue happens on my system when the CPU load is at 100%, so it might just be a question of "how graceful gstreamer can be at reducing the recording quality when overloaded". I.e. not directly a performance thing.
