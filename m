From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meson overrides compiler, ignoring stdenv
Date: Thu, 10 Sep 2020 17:56:54 +0000
Message-ID: <58831.c690582666@nixpkgs.nixlore.dev>
In-Reply-To: <58831@nixpkgs.nixlore.dev>
References: <58831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58831#issuecomment-690582666
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose that would get more in the way without `strictDeps`, but with `strictDeps` it only effect `CC_FOR_BUILD`.

https://github.com/mesonbuild/meson/pull/6512 just got merged, so we can remove the  hack next release!
