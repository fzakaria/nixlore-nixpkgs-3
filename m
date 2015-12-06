From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gstreamer 1.4 -> 1.6 and pitivi 0.94 -> 0.95
Date: Sun, 06 Dec 2015 09:54:33 +0000
Message-ID: <11491.c162292766@nixpkgs.nixlore.dev>
In-Reply-To: <11491@nixpkgs.nixlore.dev>
References: <11491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11491#issuecomment-162292766
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libgstlibav.so warning happened before I switched libav to ffmpeg. It doesn't happen now.

I rebuilt my system and tested cheese (capturing video with webcam). It sort of worked, but was really slow and dropped frames / audio. I don't know if it was like this before, as I'm now on my laptop (my main PC crashed). I'll test some more (back and forth).

I noticed in the release notes that pitivi no longer needs "clutter", so I removed that from buildInputs.
