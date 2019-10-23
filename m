From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libressl_3_0: 3.0.1 -> 3.0.2
Date: Wed, 23 Oct 2019 19:35:44 +0000
Message-ID: <71835.c545602644@nixpkgs.nixlore.dev>
In-Reply-To: <71835@nixpkgs.nixlore.dev>
References: <71835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71835#issuecomment-545602644
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since this is the first stable release of the 3.0 branch we could also bump the default libressl attribute to libressl_3_0 on master.

I added a commit that changes the default to 3.0. I also added a commit to remove 2.8. [2.8 was released with OpenBSD 6.4](https://ftp.openbsd.org/pub/OpenBSD/LibreSSL/libressl-2.8.2-relnotes.txt), [which was released on 2018-10-18](https://www.openbsd.org/64.html), more than one year ago. If I understand correctly, that makes 2.8 unsupported now.
