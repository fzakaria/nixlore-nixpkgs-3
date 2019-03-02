From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enhancement: Add HiDPI support to gohufont
Date: Sat, 02 Mar 2019 14:41:25 +0000
Message-ID: <35003.c468926368@nixpkgs.nixlore.dev>
In-Reply-To: <35003@nixpkgs.nixlore.dev>
References: <35003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35003#issuecomment-468926368
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All the hdpi variants fail to convert with bdf2psf, so it's not that easy. I'm trying to unstard what's the problem: apparently bdf2psf complains the font has zero width.
