From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Tue, 04 Aug 2020 07:06:16 +0000
Message-ID: <63720.c668420705@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-668420705
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Was there any pre-built images available yet though?

Nope, latest passing trunk build seems to be from [3 Jul](https://hydra.nixos.org/build/123379328), before the recent updates to the firmware and kernel versions. Check out https://github.com/Robertof/nixos-docker-sd-image-builder for building SD images if you have a suitable machine available.
