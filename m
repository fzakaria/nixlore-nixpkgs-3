From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No input devices available
Date: Wed, 18 Mar 2020 09:44:56 +0000
Message-ID: <80960.c600521734@nixpkgs.nixlore.dev>
In-Reply-To: <80960@nixpkgs.nixlore.dev>
References: <80960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80960#issuecomment-600521734
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One difference for me between pavucontrol showing cards and not showing cards is, when showing cards, the output of `pacmd list-modules` shows modules `module-udev-detect`, `module-alsa-card` and `module-jackdbus-detect`. These are not present in the other case.
