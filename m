From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: okular: missing gschemas
Date: Sat, 04 Mar 2017 21:48:31 +0000
Message-ID: <23474.c284185243@nixpkgs.nixlore.dev>
In-Reply-To: <23474@nixpkgs.nixlore.dev>
References: <23474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23474#issuecomment-284185243
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC `wrapGAppsHook` is extensible.  Packages can define setup hooks that extend `gappsWrapperArgs`.  Maybe it doesn't cover all use cases or something...
