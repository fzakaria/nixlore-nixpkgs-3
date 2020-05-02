From: "mdedetrich" <mdedetrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluetooth (bluez) + pulseaudio doesn't support hot swap audio
Date: Sat, 02 May 2020 10:24:41 +0000
Message-ID: <86441.c622931614@nixpkgs.nixlore.dev>
In-Reply-To: <86441@nixpkgs.nixlore.dev>
References: <86441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86441#issuecomment-622931614
X-GitHub-Login: mdedetrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so it looks like an upstream issue. Will have to wait until it gets fixed however doing the instructions in the issue fixed the problem, i.e.

> I can confirm that deleting the ~/.config/pulse plus manually changing the default audio device fixed the problem.

I will update the bluetooth wiki to mention this.
