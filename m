From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Streamline DPI settings
Date: Thu, 18 May 2017 14:56:06 +0000
Message-ID: <25892.c302429271@nixpkgs.nixlore.dev>
In-Reply-To: <25892@nixpkgs.nixlore.dev>
References: <25892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25892#issuecomment-302429271
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed fixed version -- I cherry-picked from the wrong branch, sorry.

@vcunat My thoughts too. There are also other usecases for DPI value (for example perhaps console fonts). IMHO more generic name of those two is `fonts.fontconfig.dpi` (at least it's about fonts, not about X server). I'll prepare the patch.
