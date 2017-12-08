From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] ed: fix cross build
Date: Fri, 08 Dec 2017 22:48:33 +0000
Message-ID: <32489.c350391586@nixpkgs.nixlore.dev>
In-Reply-To: <32489@nixpkgs.nixlore.dev>
References: <32489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32489#issuecomment-350391586
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Besides, `CC_FOR_BUILD` being `armv6l-unknown-linux-gnueabihf-gcc` seems wrong. `CC_FOR_BUILD` should be the native compiler, and `CC` should be the cross compiler.
