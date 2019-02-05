From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SRT support for gstreamer
Date: Tue, 05 Feb 2019 12:27:02 +0000
Message-ID: <54380.c460619855@nixpkgs.nixlore.dev>
In-Reply-To: <54380@nixpkgs.nixlore.dev>
References: <54380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54380#issuecomment-460619855
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, I cannot seem to find the decode plug-in:

I think that's because you'll have to run with the #54398 I mentioned, because (unrelated to SRT) nixpkgs current gstreamer modules are built without support for `libav` based h264 decoding.
