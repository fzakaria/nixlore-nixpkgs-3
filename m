From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.tests.ipv6.x86_64-linux fails blocking nixos channels
Date: Wed, 01 Jan 2020 18:23:34 +0000
Message-ID: <76710.c570073011@nixpkgs.nixlore.dev>
In-Reply-To: <76710@nixpkgs.nixlore.dev>
References: <76710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76710#issuecomment-570073011
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And `git bisect` on dhcpcd says the first bad commit is rsmarples/dhcpcd@569051c8aa8fc297eb8edb7bd228e0fd353d30c1 “Linux: prefer ms RA times”.
