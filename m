From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium hiDPISupport ineffectual
Date: Wed, 05 Aug 2015 04:37:27 +0000
Message-ID: <4174.c127843230@nixpkgs.nixlore.dev>
In-Reply-To: <4174@nixpkgs.nixlore.dev>
References: <4174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4174#issuecomment-127843230
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out it was reporting 96dpi because Xfce's default is to force that. I've unchecked that setting but still need to use `--force-device-scale-factor`.
