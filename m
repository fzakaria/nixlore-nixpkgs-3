From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: use Fedora's PulseAudio configuration
Date: Mon, 20 May 2019 12:48:42 +0000
Message-ID: <61746.c493972894@nixpkgs.nixlore.dev>
In-Reply-To: <61746@nixpkgs.nixlore.dev>
References: <61746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61746#issuecomment-493972894
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest traction to fix this issue upstream appears to be https://gitlab.freedesktop.org/pulseaudio/pulseaudio/merge_requests/10 from gazing at that debian bug thread. Though that does nothing for the networking issue.

It seems arch users use https://aur.archlinux.org/packages/pulseaudio-bluetooth-a2dp-gdm-fix/ so perhaps if we want to have this we can put it in the wiki adapted so it's trivial to get working in NixOS?
