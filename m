From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restarts of accountservice crashes gnome3
Date: Fri, 12 Oct 2018 14:29:00 +0000
Message-ID: <47475.c429345231@nixpkgs.nixlore.dev>
In-Reply-To: <47475@nixpkgs.nixlore.dev>
References: <47475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47475#issuecomment-429345231
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those looking to work around this, it should be sufficient to remove any `services.xserver.displayManager.gdm.autoLogin` config. (Untested).
