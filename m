From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] handbrake: 1.1.2 -> 1.2.0
Date: Thu, 27 Dec 2018 18:33:58 +0000
Message-ID: <52453.c450206408@nixpkgs.nixlore.dev>
In-Reply-To: <52453@nixpkgs.nixlore.dev>
References: <52453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52453#issuecomment-450206408
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the considerations may be:
Instead of FFMpeg_4: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/ffmpeg/generic.nix. Since FFMpeg in Nix is:
https://github.com/NixOS/nixpkgs/blob/830599debecac99f0215029c922879af84be386e/pkgs/development/libraries/ffmpeg/generic.nix#L23

To use FFMpeg-full: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/ffmpeg-full/default.nix

FFMpeg-full has more codecs/containers for input and more processing possibilities, which seems sane for the rich video transcoder.
