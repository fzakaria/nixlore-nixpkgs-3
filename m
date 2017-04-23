From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system-config-printer: No GSettings schemas are installed on the system
Date: Sun, 23 Apr 2017 13:38:25 +0000
Message-ID: <24880.c296444014@nixpkgs.nixlore.dev>
In-Reply-To: <24880@nixpkgs.nixlore.dev>
References: <24880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24880#issuecomment-296444014
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bdimcheff `firefox` should be fixed since 56ca347872ea8fd6e52d9cca19d42cc738e5569d and `firefox-bin` since 6df350ffc81e2a5891daa4962f68014378308c1c; native print dialog works for me in `chromium` and I'm not sure whether it needs `wrapGAppsHook`.
