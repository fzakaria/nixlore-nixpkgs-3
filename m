From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualbox guest additions grsecurity desktop
Date: Sun, 05 Jun 2016 22:18:24 +0000
Message-ID: <16016.c223841282@nixpkgs.nixlore.dev>
In-Reply-To: <16016@nixpkgs.nixlore.dev>
References: <16016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16016#issuecomment-223841282
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unclear on what you've done here: are you running virtualbox on a grsec kernel or grsec within virtualbox? Anyway, I'm still waiting on darwin builds to complete so staging can be merged into master. Until then, I'm inclined to say grsec on anything but a headless server is unlikely to be a good experience.
