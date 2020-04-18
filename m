From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: alsa-lib looking for plugin .so in the wong derivation
Date: Sat, 18 Apr 2020 14:18:15 +0000
Message-ID: <6860.c615879126@nixpkgs.nixlore.dev>
In-Reply-To: <6860@nixpkgs.nixlore.dev>
References: <6860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6860#issuecomment-615879126
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or we could just bring back the original patch.

> By the way, looks like `alsaPluginWrapper` should be removed. Looks like there used to be a [patch](https://github.com/NixOS/nixpkgs/commit/862fcb0) in Nixpkgs that made `alsa-lib` respect this environment variable, but now it is [gone](https://github.com/NixOS/nixpkgs/commit/862fcb0).
