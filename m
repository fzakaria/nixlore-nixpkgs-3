From: "jsravn" <jsravn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-desktop-portal-wlr: init at 0.1.0
Date: Fri, 05 Jun 2020 12:21:04 +0000
Message-ID: <83485.c639447738@nixpkgs.nixlore.dev>
In-Reply-To: <83485@nixpkgs.nixlore.dev>
References: <83485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83485#issuecomment-639447738
X-GitHub-Login: jsravn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As for Chromium 73+ the Arch wiki says the feature is behind the enable-webrtc-pipewire-capturer flag, but I personally can't see it.

It looks like the NixOS chromium package isn't built with RTC_USE_PIPEWIRE=true which adds that flag.
