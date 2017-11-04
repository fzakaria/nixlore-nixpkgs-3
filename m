From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] display-managers: make lightdm the default
Date: Sat, 04 Nov 2017 12:18:34 +0000
Message-ID: <30890.c341892528@nixpkgs.nixlore.dev>
In-Reply-To: <30890@nixpkgs.nixlore.dev>
References: <30890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30890#issuecomment-341892528
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thing is: the reason why I asked is because I'm not a big fan of keeping dead software in a maintained distro.
For instance we deprecated the usage of the EOLed Synaptics Touchpad driver (although it's still working fine, see https://github.com/NixOS/nixpkgs/commit/9d2777a5a5f861a727d09c3ecdeffd8c72c143b7).

In the end Nix provides a rich composition API, so if people really want to use dead software they can still build an overlay :-)
