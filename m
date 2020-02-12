From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sound broken in Firefox 72 (ALSA)
Date: Wed, 12 Feb 2020 12:31:45 +0000
Message-ID: <79310.c585183872@nixpkgs.nixlore.dev>
In-Reply-To: <79310@nixpkgs.nixlore.dev>
References: <79310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79310#issuecomment-585183872
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the build logs at https://hydra.nixos.org/build/111006171 and I saw it was configured with `--enable-alsa --enable-pulseaudio`. So, it should be enabled, though I wonder if building *without* pulseaudio support might make a difference...

@krackout Does sound work for you with the Debian package? What version is that on?
