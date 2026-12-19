From: "yangm97" <yangm97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suggestion: Include `plasma-welcome` in KDE Plasma module
Date: Sat, 19 Dec 2026 16:12:53 +0000
Message-ID: <604575.c7870335463@nixpkgs.nixlore.dev>
In-Reply-To: <604575@nixpkgs.nixlore.dev>
References: <604575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/604575#issuecomment-7870335463
X-GitHub-Login: yangm97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nothing plasma-welcome attempts to set up actually makes sense to do on NixOS, as it's all managed by your NixOS config. Not shipping it is a deliberate decision. Why do you actually want it?

What exactly does it try to set up? On the surface it seems to be just a tool do display some welcoming tips and can be customized to give NixOS advice as well such as warning that Software Center requires flatpak enabled to work (if the GUI installer doesn't enable it in the config by default), hide irrelevant pages, add release notes etc. 

I mean we have a GUI NixOS installer nowadays, so I don't think this would be _haram_.
