From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] plasma: 5.10.5 -> 5.11.1
Date: Sun, 15 Oct 2017 20:33:29 +0000
Message-ID: <30305.c336739481@nixpkgs.nixlore.dev>
In-Reply-To: <30305@nixpkgs.nixlore.dev>
References: <30305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30305#issuecomment-336739481
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do you think we could start to enable it in nixos for kde?

Not yet. Just like we have a custom `startkde` script to start an X11 session, we need custom `startplasma` and `startplasmacompositor` scripts.
