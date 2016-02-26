From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: 43.0.4 -> 44.0
Date: Fri, 26 Feb 2016 23:05:24 +0000
Message-ID: <12646.c189520070@nixpkgs.nixlore.dev>
In-Reply-To: <12646@nixpkgs.nixlore.dev>
References: <12646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12646#issuecomment-189520070
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ericsagnes It seems so. When Chinese fonts (e.g. source-han-sans-simplified-chinese and source-han-sans-traditional-chinese) are installed alongside Japanese fonts (source-han-sans-japanese), font rendering for Japanese glyphs are broken. It worked fine in 43. If Chinese fonts are not installed, it works fine.
