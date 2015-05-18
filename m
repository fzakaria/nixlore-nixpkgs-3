From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: alsa-lib looking for plugin .so in the wong derivation
Date: Mon, 18 May 2015 07:14:36 +0000
Message-ID: <6860.c102944673@nixpkgs.nixlore.dev>
In-Reply-To: <6860@nixpkgs.nixlore.dev>
References: <6860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6860#issuecomment-102944673
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, looks like `alsaPluginWrapper` should be removed. Looks like there used to be a [patch](https://github.com/NixOS/nixpkgs/commit/862fcb0) in Nixpkgs that made `alsa-lib` respect this environment variable, but now it is [gone](https://github.com/NixOS/nixpkgs/commit/ab8ef63).
