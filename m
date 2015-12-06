From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gstreamer 1.4 -> 1.6 and pitivi 0.94 -> 0.95
Date: Sun, 06 Dec 2015 10:16:44 +0000
Message-ID: <11491.c162297943@nixpkgs.nixlore.dev>
In-Reply-To: <11491@nixpkgs.nixlore.dev>
References: <11491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11491#issuecomment-162297943
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking this was due to the switch from libav to ffmpeg in gst-libav, but cheese doesn't use gst-libav. So this is simply a really bad performance regression in gstreamer!?
