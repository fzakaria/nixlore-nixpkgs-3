From: "gmarmstrong" <gmarmstrong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Bluetooth
Date: Fri, 01 Jun 2018 20:22:16 +0000
Message-ID: <13289.c393998727@nixpkgs.nixlore.dev>
In-Reply-To: <13289@nixpkgs.nixlore.dev>
References: <13289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13289#issuecomment-393998727
X-GitHub-Login: gmarmstrong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was receiving that same `Connection Failed: DBusFailedError: Protocol not available` from `blueman-manager`, and I solved this by running `systemctl --user daemon-reload; systemctl --user restart pulseaudio` (which is noted in *Using Bluetooth headsets with PulseAudio*) before connecting. I imagine I'll need to do this every time I want to connect to my headset...
