From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-wayland cannot be started if it is already running
Date: Sun, 04 Oct 2020 14:59:24 +0000
Message-ID: <87895.c703267798@nixpkgs.nixlore.dev>
In-Reply-To: <87895@nixpkgs.nixlore.dev>
References: <87895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87895#issuecomment-703267798
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@evils: There are various ways `nix-env` might cause you to run an outdated or modified version of Firefox, especially if you do not update your `nix-env` with every channel/flake update.

On my end, after updating to 20.09, the issue is gone again, so as far as I am concerned this can be closed as fixed.
