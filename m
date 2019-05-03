From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] spotify: 1.0.96.181.gf6bc1b6b-12 -> 1.1.5.153.gf614956d-16
Date: Fri, 03 May 2019 08:23:32 +0000
Message-ID: <57800.c489003890@nixpkgs.nixlore.dev>
In-Reply-To: <57800@nixpkgs.nixlore.dev>
References: <57800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57800#issuecomment-489003890
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.1.5 is out (I feel like they use dice to determine their version numbers). Unfortunately it doesn't fix the issue. There is a [workaround](https://community.spotify.com/t5/Desktop-Linux/1-0-98-1-1-0-Crash-when-using-ALSA/m-p/4739587/highlight/true#M18051) using pulseaudio emulation for alsa which we may want to adapt if this remains unfixed much longer.
