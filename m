From: "nioncode" <nioncode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Disabling pulseaudio headphone mic boost
Date: Tue, 25 Dec 2018 22:47:10 +0000
Message-ID: <24184.c449877635@nixpkgs.nixlore.dev>
In-Reply-To: <24184@nixpkgs.nixlore.dev>
References: <24184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24184#issuecomment-449877635
X-GitHub-Login: nioncode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chris-martin Did you come up with a better solution than to put it into sessionCommands? It would be better to modify the PulseAudio config files, because without the noise will re-appear when switching output configurations in PulseAudio until the command is executed again.
