From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meson support for clang broken
Date: Fri, 04 May 2018 14:52:49 +0000
Message-ID: <39936.c386626443@nixpkgs.nixlore.dev>
In-Reply-To: <39936@nixpkgs.nixlore.dev>
References: <39936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39936#issuecomment-386626443
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't even find where `cc` is being set. https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/meson/default.nix#L54-L70 I'd hope would help too.

Coincidentally I also opened https://github.com/mesonbuild/meson/issues/3282, a while back, which I'm guessing would be a better solution to whatever prompted @shlevy to add those vars.
