From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium hiDPISupport ineffectual
Date: Tue, 04 Aug 2015 23:39:19 +0000
Message-ID: <4174.c127797172@nixpkgs.nixlore.dev>
In-Reply-To: <4174@nixpkgs.nixlore.dev>
References: <4174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4174#issuecomment-127797172
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I compiled Chromium 45 beta with `enable_hidpi=1` and hidpi is working perfectly. I'm not sure if the switch actually changed anything, I haven't tried without it.

I didn't have to use the `--force-device-scale-factor` flag, using GDM and GNOME 3 at least.
