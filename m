From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNU Octave has lost its GUI?
Date: Sat, 30 Dec 2017 05:35:26 +0000
Message-ID: <33160.c354528856@nixpkgs.nixlore.dev>
In-Reply-To: <33160@nixpkgs.nixlore.dev>
References: <33160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33160#issuecomment-354528856
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, yes, I had overlooked `octaveFull`; thanks.

Having installed `octaveFull` rather than `octave`, Octave starts its GUI if I run it in the command-line (with or without `--force-gui`), but trying to run it with `dmenu_run` still doesn't work, with no messages in the journal or `/var/log/X.0.log`.
