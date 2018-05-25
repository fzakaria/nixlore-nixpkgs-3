From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kate fails to start unless QT_QPA_PLATFORM_PLUGIN_PATH is set
Date: Fri, 25 May 2018 11:16:44 +0000
Message-ID: <41026.c392021818@nixpkgs.nixlore.dev>
In-Reply-To: <41026@nixpkgs.nixlore.dev>
References: <41026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41026#issuecomment-392021818
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For any passers-by who happen to read this:

It's not necessary to install KDE and it's not necessary to install anything system-wide. Simply installing with `nix-env -iA nixpkgs.kate` makes kate work without issues.

It finds the appropriate things via your profile, it's only the environment method via `nix-shell` that doesn't work.
