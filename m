From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mendeley: Re-link with qt 5.9
Date: Sun, 14 Jan 2018 18:54:26 +0000
Message-ID: <33864.c357532987@nixpkgs.nixlore.dev>
In-Reply-To: <33864@nixpkgs.nixlore.dev>
References: <33864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33864#issuecomment-357532987
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I previously experienced either warnings or a graphical glitch when not attempting to match the Qt version they bundled.

I just tried this and it .. looks good to me?

I checked with `LD_DEBUG=libs` and `/proc/$pid/maps` -- no Qt 5.6 usage in sight! (I was worried my environment might have it around and that's why it "worked").

Glad we can move to 5.9, thanks for the PR!
