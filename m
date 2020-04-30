From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liberation_ttf_v2: 2.00.4 -> 2.1.0
Date: Thu, 30 Apr 2020 09:24:25 +0000
Message-ID: <86343.c621719240@nixpkgs.nixlore.dev>
In-Reply-To: <86343@nixpkgs.nixlore.dev>
References: <86343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86343#issuecomment-621719240
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc Any idea why, say, `cvc4` is shown as rebuilt? Doesn't depend on either version of Liberation fonts on my system from `master` (and hopefully it shouldn't…)

It is true that OpenJDK and LibreOffice do depend on fonts at the build time.
