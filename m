From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntopng: Add patch needed to build with newer libpcap
Date: Thu, 19 Sep 2019 10:19:22 +0000
Message-ID: <69080.c533066470@nixpkgs.nixlore.dev>
In-Reply-To: <69080@nixpkgs.nixlore.dev>
References: <69080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69080#issuecomment-533066470
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You need to remove the `broken = true; # broken since commit "libpcap: 1.8.1 -> 1.9.0"` as well

Thanks, done.

Maybe it would be a good idea to update to version 3.8 someday...
