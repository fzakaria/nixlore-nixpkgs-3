From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME keyboard shortcuts settings incomplete
Date: Tue, 02 Apr 2019 11:13:23 +0000
Message-ID: <19590.c478950634@nixpkgs.nixlore.dev>
In-Reply-To: <19590@nixpkgs.nixlore.dev>
References: <19590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19590#issuecomment-478950634
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mutter keybindings are not available in control center in NixOS when `services.xserver.desktopManager.gnome3.enable = true`. Explicitly adding mutter to `environment.systemPackages` fixes it.

Should mutter perhaps be added to `gnome3.corePackages`?
