From: "Vizaxo" <Vizaxo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/exwm: allow custom Emacs load script
Date: Sun, 01 Sep 2019 01:16:36 +0000
Message-ID: <62104.c526877478@nixpkgs.nixlore.dev>
In-Reply-To: <62104@nixpkgs.nixlore.dev>
References: <62104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62104#issuecomment-526877478
X-GitHub-Login: Vizaxo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the use-case for this?

It allows some Emacs init code to be conditionally run depending on whether or not Emacs is launched from the command line or as the window manager, without having to make any changes to the init file.

Currently, the only conditional option is whether to enable the default config or not. I don't use the default config, so I've set the load script to just initialise exwm and the rest of the configuration is done in my init file.
