From: "adamdicarlo0" <adamdicarlo0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: policykit is effectively broken for programs outside the global environment
Date: Tue, 08 Apr 2025 18:21:20 +0000
Message-ID: <29048.c2787315785@nixpkgs.nixlore.dev>
In-Reply-To: <29048@nixpkgs.nixlore.dev>
References: <29048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29048#issuecomment-2787315785
X-GitHub-Login: adamdicarlo0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [...] what we need to do is to think really hard about the security implications of patching polkit and then subsequently do just that.

Are packages installed via nix-shell, nix develop, and home manager all separate cases, or all one case? (I think they're all one case, but I'm not sure about that... 🤔 )

Are other distros able to do the equivalent? For instance, can [some distro] run a `gparted` Flatpak/Snap/AppImage with `pkexec`?
