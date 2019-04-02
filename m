From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meson overrides compiler, ignoring stdenv
Date: Tue, 02 Apr 2019 19:00:48 +0000
Message-ID: <58831.c479149286@nixpkgs.nixlore.dev>
In-Reply-To: <58831@nixpkgs.nixlore.dev>
References: <58831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58831#issuecomment-479149286
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That should only be used when cross compiling. It's maybe this line that we need to fix:

https://github.com/NixOS/nixpkgs/blob/7c337cc807f2618e5f162a647e974cffcda86122/pkgs/development/tools/build-managers/meson/setup-hook.sh#L27
