From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] navidrome: init at 0.23.1
Date: Sat, 20 Jun 2020 10:31:11 +0000
Message-ID: <88928.c646974323@nixpkgs.nixlore.dev>
In-Reply-To: <88928@nixpkgs.nixlore.dev>
References: <88928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88928#issuecomment-646974323
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj ok, I've made a terrible mess but now the git tree should be clean.

Anyway I've added the `ffmpeg` dependency as done in the [youtube-dl derivation](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/youtube-dl/default.nix), it's the first package using `ffmpeg` that came to my mind.

However I remember that wen I tried to write the derivation using `buildGoModule` (or `buildGoPackage`?) I had the problem that npm needed the network connectivity, as you are saying.

i think that now the PR should be ready to be merged.
