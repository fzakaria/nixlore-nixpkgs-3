From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum: Add QT_QPA_PLATFORM_PLUGIN_PATH
Date: Wed, 07 Feb 2018 13:16:39 +0000
Message-ID: <33146.c363765509@nixpkgs.nixlore.dev>
In-Reply-To: <33146@nixpkgs.nixlore.dev>
References: <33146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33146#issuecomment-363765509
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel @joachifm without this change, what are the instructions for running QT apps that have this problem without requiring some nix-shell wrapping for them? I agree with @yegortimoshenko that I'd rather have this broken in `nix-shell` than anywhere else, it's quite sad that these applications can't be installed through `nix-env` anymore.
