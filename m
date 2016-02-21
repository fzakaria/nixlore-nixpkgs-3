From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Improve and standardize input methods
Date: Sun, 21 Feb 2016 13:35:42 +0000
Message-ID: <11254.c186823628@nixpkgs.nixlore.dev>
In-Reply-To: <11254@nixpkgs.nixlore.dev>
References: <11254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11254#issuecomment-186823628
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed that uim (Anthy and SKK) works on Konsole (Qt4) and Firefox (GTK+2).

It does not work on Flash nor text fields on uim-pref-gtk and uim-pref-gtk3, but it seems not related to this PR because it does not work on stable branch neither.
