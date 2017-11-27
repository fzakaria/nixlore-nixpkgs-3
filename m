From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Iosevka: build from source, custom font sets
Date: Mon, 27 Nov 2017 01:13:08 +0000
Message-ID: <31835.c347054987@nixpkgs.nixlore.dev>
In-Reply-To: <31835@nixpkgs.nixlore.dev>
References: <31835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31835#issuecomment-347054987
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've enabled building Iosevka on Darwin in https://github.com/NixOS/nixpkgs/compare/6a23fb10...f557844c . Supporting aarch64 involves an additional challenge: [otfcc/premake5.lua](https://github.com/caryll/otfcc/blob/77134110/premake5.lua) has no provisions for this architecture. (I'm not going to take it upon myself.)
