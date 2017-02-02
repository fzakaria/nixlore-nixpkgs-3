From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Drop old ffmpegs
Date: Thu, 02 Feb 2017 15:13:23 +0000
Message-ID: <22372.c276984289@nixpkgs.nixlore.dev>
In-Reply-To: <22372@nixpkgs.nixlore.dev>
References: <22372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22372#issuecomment-276984289
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

freerdpStable can be dropped - it's so bugridden that it's practically unusable.

gst_ffmpeg is part of legacy gstreamer which is still in use by quite a few packages.
