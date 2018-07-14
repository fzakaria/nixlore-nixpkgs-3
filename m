From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: export QT_PLUGIN_PATH in shellHook
Date: Sat, 14 Jul 2018 16:22:21 +0000
Message-ID: <42864.c405033863@nixpkgs.nixlore.dev>
In-Reply-To: <42864@nixpkgs.nixlore.dev>
References: <42864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42864#issuecomment-405033863
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer it is already wrapped. I am specifically targeting the developing phase when you are in your `$ nix-shell -A wireshark`  and want to run the build/run/wiresahrk binary (i.e., no installPhase, no wrapper). Or do you mean it should be wrapped as a postBuild hook ? that would work too
