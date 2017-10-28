From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: fix .desktop file name
Date: Sat, 28 Oct 2017 12:05:50 +0000
Message-ID: <23518.c340186176@nixpkgs.nixlore.dev>
In-Reply-To: <23518@nixpkgs.nixlore.dev>
References: <23518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23518#issuecomment-340186176
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like an obvious fix. Our xdg-utils version is `1.1.2` by now. Does that have our required patch?
EDIT it does https://github.com/freedesktop/xdg-utils/commit/9dac27a442b0e44b3f235798b77715e26169500f
