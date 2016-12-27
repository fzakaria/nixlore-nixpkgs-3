From: "Hodapp87" <Hodapp87@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: 2.0.7 -> 2.2.0
Date: Tue, 27 Dec 2016 14:35:47 +0000
Message-ID: <21433.c269333748@nixpkgs.nixlore.dev>
In-Reply-To: <21433@nixpkgs.nixlore.dev>
References: <21433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21433#issuecomment-269333748
X-GitHub-Login: Hodapp87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still trying to understand whether it's even a build issue upstream, or some other strange interaction.

If I run Darktable's `build.sh`, it produces binaries that still lack the right path to `libdarktable.so`, but it then tells me to run `cmake --build .. -target install -- -j4` and the resultant binaries from that are fine. Likewise, if I run `make install` from that, they are fine.
