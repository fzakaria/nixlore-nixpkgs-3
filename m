From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termplay: init at 2.0.4
Date: Sat, 05 May 2018 21:21:09 +0000
Message-ID: <40009.c386835850@nixpkgs.nixlore.dev>
In-Reply-To: <40009@nixpkgs.nixlore.dev>
References: <40009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40009#issuecomment-386835850
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You will need to wrap the binary with `GST_PLUGIN_SYSTEM_PATH_1_0`, see https://github.com/NixOS/nixpkgs/blob/f14e4caccf94abbc282e7b8a4c38e5b7f7bca31c/pkgs/applications/audio/clementine/default.nix#L83-L86
