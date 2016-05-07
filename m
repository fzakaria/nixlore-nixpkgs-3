From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XFCE is slow and missing icons in current unstable channel
Date: Sat, 07 May 2016 23:04:35 +0000
Message-ID: <15174.c217674141@nixpkgs.nixlore.dev>
In-Reply-To: <15174@nixpkgs.nixlore.dev>
References: <15174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15174#issuecomment-217674141
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We had a proposition recently to add "checked path" builtin, like `builtins.checkPath libmtp "lib/udev/rules.d"` and some syntactic sugar to make this easier. The idea is to check if the path does really exist in derivation before building something that depends on it. It would require changes both in Nix the daemon and Nix the language, though, and also an extension for `.drv` format (as I imagine). Don't expect it soon ;_;.
