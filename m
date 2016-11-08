From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Backport Plasma 5.8
Date: Tue, 08 Nov 2016 16:14:43 +0000
Message-ID: <20197.c259181064@nixpkgs.nixlore.dev>
In-Reply-To: <20197@nixpkgs.nixlore.dev>
References: <20197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20197#issuecomment-259181064
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The network manager widget does not work. I see two different error messages:

I can't reproduce this. You have `networking.networkmanager.enable = true;` in `configuration.nix`, and `plasma-nm` is not installed in your user's profile?
