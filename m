From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-podcasts: 25.3 -> 26.0
Date: Sun, 20 Dec 2026 00:50:46 +0000
Message-ID: <604619.c7877774955@nixpkgs.nixlore.dev>
In-Reply-To: <604619@nixpkgs.nixlore.dev>
References: <604619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604619#issuecomment-7877774955
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm patching out `cargo-vendor-filterer` instead of packaging it, as nixpkgs deals with cargoDeps on its own anyway.

Also doesn't seem to be used outside the dist script, so sounds reasonable to me.
