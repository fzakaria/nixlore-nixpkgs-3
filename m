From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Remove disabling of use_vaapi on >= 152
Date: Thu, 31 Dec 2026 09:39:10 +0000
Message-ID: <592158.c8250334215@nixpkgs.nixlore.dev>
In-Reply-To: <592158@nixpkgs.nixlore.dev>
References: <592158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592158#issuecomment-8250334215
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would permit using https://github.com/AsahiLinux/asahi-va-driver on Asahi Linux, which generally seems to work better than v4l2, even though it is a translation. It seems that chromium has some weird assumptions with V4L2...

Didn't want to build Chromium tbh, but I got hardware video decoding on the flatpak Chromium working this way.
