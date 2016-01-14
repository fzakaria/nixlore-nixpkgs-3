From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium doesn't see WideVine component needed by Netflix, even if enabled
Date: Thu, 14 Jan 2016 00:34:33 +0000
Message-ID: <8479.c171484168@nixpkgs.nixlore.dev>
In-Reply-To: <8479@nixpkgs.nixlore.dev>
References: <8479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8479#issuecomment-171484168
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still experiencing this. Both with `chromium` and `chromiumDev` with `nixpkgs.config.chromium.enableWidevine = true`.

PepperFlash works, but Widevine does not.
