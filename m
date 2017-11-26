From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rebuild causes sudo to be required to adjust screen brightness
Date: Sun, 26 Nov 2017 10:12:54 +0000
Message-ID: <14168.c346997269@nixpkgs.nixlore.dev>
In-Reply-To: <14168@nixpkgs.nixlore.dev>
References: <14168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14168#issuecomment-346997269
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chris-martin are you using GDM? If so I think this is finally fixed here: https://github.com/NixOS/nixpkgs/issues/21439#event-1348870891 (at least until we introduce wayland).

This still seems to happen for 17.09 after a `rebuild-switch` and the workaround seems to be a reboot.
