From: "rtreffer" <rtreffer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry pi 3: change governor and dynamic cpu frequence scaling
Date: Fri, 24 May 2019 17:24:07 +0000
Message-ID: <43450.c495719166@nixpkgs.nixlore.dev>
In-Reply-To: <43450@nixpkgs.nixlore.dev>
References: <43450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43450#issuecomment-495719166
X-GitHub-Login: rtreffer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I derived a kernel with the patches from https://github.com/vianpl/linux/tree/rpi-cpufreq and it worked.

It is totally doable. Compiling a kernel took ~3 days though.
