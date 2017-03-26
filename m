From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can I replace systemd with OpenRC or runit on NixOS?
Date: Sun, 26 Mar 2017 10:46:06 +0000
Message-ID: <24346.c289271989@nixpkgs.nixlore.dev>
In-Reply-To: <24346@nixpkgs.nixlore.dev>
References: <24346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24346#issuecomment-289271989
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing, as I belive the question has been answered, and I feel like the discussion is heading down an all too familiar path ... @crocket you may want to check out guixsd if systemd is a blocker; otherwise I think there's no way around writing some code yourself at this point (see runix, not-os, &c for inspiration).
