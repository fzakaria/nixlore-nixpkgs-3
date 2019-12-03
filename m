From: "vdot0x23" <vdot0x23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kodiPlugins not working
Date: Tue, 03 Dec 2019 22:20:03 +0000
Message-ID: <74937.c561383473@nixpkgs.nixlore.dev>
In-Reply-To: <74937@nixpkgs.nixlore.dev>
References: <74937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74937#issuecomment-561383473
X-GitHub-Login: vdot0x23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It remains undocumented

I will add it to the unofficial wiki if i can get it working :)

> and activate them manually in the ui.

They don't seem to appear in the interface under "My add-ons". However, they are now present in `nix/store/[snip]kodi-with-plugins[snip]`.  I imagine my `configuration.nix` should declare somewhere, that this kodi-with-plugins should be used?


> Additionally, NixOS isn't going to manage anything under $HOME.

Ah yeah, forgot about that.
