From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to update xfce due to gst-plugins-good not building
Date: Mon, 05 Sep 2016 04:42:37 +0000
Message-ID: <18304.c244657791@nixpkgs.nixlore.dev>
In-Reply-To: <18304@nixpkgs.nixlore.dev>
References: <18304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18304#issuecomment-244657791
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have nixpkgs.config.pulseaudio enabled?

Yes.

I wanted to wait until I could test if this worked before posting a comment, but somehow this time chromium-browser had to be built locally instead of using the cached one from hydra, and it's been going for 6 hours now. Looks like I got past the gst-plugins package though; thank you for your suggestion.
