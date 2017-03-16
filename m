From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal-install: missing libgmp.so
Date: Thu, 16 Mar 2017 17:16:30 +0000
Message-ID: <23953.c287128373@nixpkgs.nixlore.dev>
In-Reply-To: <23953@nixpkgs.nixlore.dev>
References: <23953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23953#issuecomment-287128373
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you run `type -a cabal` and `ldd $(which cabal)`?
