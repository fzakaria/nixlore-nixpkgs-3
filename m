From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphical profile wrongly set PulseAudio system-wide
Date: Mon, 01 Jul 2019 23:47:36 +0000
Message-ID: <63897.c507464726@nixpkgs.nixlore.dev>
In-Reply-To: <63897@nixpkgs.nixlore.dev>
References: <63897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63897#issuecomment-507464726
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently it was `hardware.pulseaudio.systemWide=true;`  from `<nixos/profiles/graphical.nix>` which gave me trouble.
Still keeping this issue as the graphical profile should be the easy way to configure a graphical shell,but gave me huge headaches
