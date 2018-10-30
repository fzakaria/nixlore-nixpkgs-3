From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable hasn't updated for 2 weeks
Date: Tue, 30 Oct 2018 12:24:23 +0000
Message-ID: <49384.c434279775@nixpkgs.nixlore.dev>
In-Reply-To: <49384@nixpkgs.nixlore.dev>
References: <49384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49384#issuecomment-434279775
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The main blocker ATM seems chromium

This doesn't look likely to me.

Notice the last three chromium failures:
https://hydra.nixos.org/build/83212787
https://hydra.nixos.org/build/83210109
https://hydra.nixos.org/build/83031693

They all failed within a few minutes with the same error described above, so they're unlikely to have been resource hogs.
