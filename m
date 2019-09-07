From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-kernel: HID_BATTERY_STRENGTH=yes
Date: Sat, 07 Sep 2019 19:40:13 +0000
Message-ID: <68149.c529140872@nixpkgs.nixlore.dev>
In-Reply-To: <68149@nixpkgs.nixlore.dev>
References: <68149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68149#issuecomment-529140872
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! It seems my bluetooth speakers only expose their battery status when in HFP mode, and I couldn't get pulseaudio to switch to it due to https://gitlab.freedesktop.org/pulseaudio/pulseaudio/issues/122, so I can't test battery status appearing `upower -d` on my system, but if kernels build, also in favor of merging this in :-)
