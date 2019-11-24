From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Regroup all themes under data/themes
Date: Sun, 24 Nov 2019 19:58:23 +0000
Message-ID: <74060.c557922224@nixpkgs.nixlore.dev>
In-Reply-To: <74060@nixpkgs.nixlore.dev>
References: <74060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74060#issuecomment-557922224
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that the GTK theming libraries (_engines_) should not be at `pkgs/desktops`. In my understanding this directory is for desktop environments, and not for single libraries.

Maybe they should go to `pkgs/development/libraries`, like the `qvantum` package. But I am not sure.
