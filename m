From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling the SLiM display manager is stateful and breaks later enabling the xpra DM
Date: Mon, 13 Aug 2018 18:01:17 +0000
Message-ID: <44941.c412609200@nixpkgs.nixlore.dev>
In-Reply-To: <44941@nixpkgs.nixlore.dev>
References: <44941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44941#issuecomment-412609200
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's nothing stateful, it's just that the default value of `services.displayManager.slim.enable` is `true`.

IIRC there's similar other things in the X server module, for instance `xterm` the desktop manager is enabled by default. Would be nice to get these fixed.
