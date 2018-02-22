From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium dead on release 17.09?
Date: Thu, 22 Feb 2018 00:30:23 +0000
Message-ID: <35296.c367525910@nixpkgs.nixlore.dev>
In-Reply-To: <35296@nixpkgs.nixlore.dev>
References: <35296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35296#issuecomment-367525910
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course, this is bound to happen, when I come home in the middle of the night, drunk. Ok, let's see.

Mojom generation seems to break in [semi-random ways](https://groups.google.com/a/chromium.org/forum/#!msg/chromium-dev/l_0OzLBq7PM/Bkfns2ZwAAAJ).
In the AUR thread [here](https://aur.archlinux.org/packages/chromium-dev/?%3Bcomments=all&comments=all#comment-622870) and [here](https://aur.archlinux.org/packages/chromium-dev/?%3Bcomments=all&comments=all#comment-551721), people posted patches. I'll try to use those as a reference, to make `message_port.mojom.h` depend on `blob.mojom.h`.

cc @aszlig @YorikSar do you think, I'm on the right track with this?
