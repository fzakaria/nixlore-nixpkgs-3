From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] browserpass: init at 1.0.2
Date: Mon, 10 Apr 2017 20:24:31 +0000
Message-ID: <24803.c293067983@nixpkgs.nixlore.dev>
In-Reply-To: <24803@nixpkgs.nixlore.dev>
References: <24803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24803#issuecomment-293067983
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have also been using this very useful chrome extension in my own nixos configuration, but hadn't packaged it up as a module like in this pull request. If it's useful, see these as well:
https://github.com/danielfullmer/nixrc/blob/master/pkgs/browserpass/default.nix
and
https://github.com/danielfullmer/nixrc/blob/master/profiles/desktop/default.nix#L197

@pajowu  Instead of using the prebuilt binary from upstream, I'd recommend using `buildGoPackage` against the source code.
