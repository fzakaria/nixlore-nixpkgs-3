From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify: 1.0.96.181 -> 1.1.10.546
Date: Sat, 03 Aug 2019 02:45:18 +0000
Message-ID: <65602.c517888194@nixpkgs.nixlore.dev>
In-Reply-To: <65602@nixpkgs.nixlore.dev>
References: <65602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65602#issuecomment-517888194
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now, spotify 1.0.x (on 19.03) connects to my pulseaudio through the alsa emulation. So I assume it would work with plain ALSA. Meaning, my patch might break backwards compatibility?
