From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spideroak GUI does not work in unstable
Date: Mon, 20 Mar 2017 13:33:45 +0000
Message-ID: <23960.c287759876@nixpkgs.nixlore.dev>
In-Reply-To: <23960@nixpkgs.nixlore.dev>
References: <23960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23960#issuecomment-287759876
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python uses the default zlib which is currently 1.2.11.

I see the following options:
- override Python expression and use an older version of zlib
- let spideroak use our version of libpng.

cc @vcunat @Fuuzetsu
