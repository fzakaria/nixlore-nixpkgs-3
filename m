From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: derive active users from utmp
Date: Thu, 31 Dec 2026 07:55:42 +0000
Message-ID: <569623.c8248160739@nixpkgs.nixlore.dev>
In-Reply-To: <569623@nixpkgs.nixlore.dev>
References: <569623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569623#issuecomment-8248160739
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also AFAIK, utmp only works on glibc and not on musl, and utmp is deprecated in glibc as well: https://github.com/bminor/glibc/blob/04e750e75b73957cf1c791535a3f4319534a52fc/NEWS#L642-L650
