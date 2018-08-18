From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: font-manager uses 100% CPU/infinite loop
Date: Sat, 18 Aug 2018 02:32:55 +0000
Message-ID: <21522.c414026679@nixpkgs.nixlore.dev>
In-Reply-To: <21522@nixpkgs.nixlore.dev>
References: <21522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21522#issuecomment-414026679
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report.

Tested locally, 895 fonts (don't ask) and it sits at ~0% cpu usage at rest.

When following the reproduction instructions it does use 100% cpu for a small while, but goes back to 0%.

Verified using:
```
/nix/store/jlqk1dcy2zbiwb01gdm83iq42fyv3r0l-font-manager-0.7.3
```
With my lack of repro, plus the time since last activity, I'm closing; do re-open if you still can reproduce the issue with recent revisions.
