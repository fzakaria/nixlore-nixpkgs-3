From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] installer: Enable pulseaudio in all graphical iso's
Date: Sat, 23 Feb 2019 02:38:43 +0000
Message-ID: <56167.c466608556@nixpkgs.nixlore.dev>
In-Reply-To: <56167@nixpkgs.nixlore.dev>
References: <56167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56167#issuecomment-466608556
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Disabling `sound.enable` seems to have been a very conscious decision made in #35355 which I'm not about to question.

There I'm not questioning the decision (I'm fine with making the default system smaller), I'm questioning the implementation that broke ALSA for _all_ users who didn't have an explicit `sound.enable = true;` line in their configs.

Here I'm questioning the leap from "let's have sound in graphical installer ISOs" (I agree, let's) to "let's run PulseAudio daemon in installer ISOs".
