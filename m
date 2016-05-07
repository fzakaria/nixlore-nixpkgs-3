From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdpUnstable: 1.2.0-beta1+andoid7 -> git master
Date: Sat, 07 May 2016 15:38:14 +0000
Message-ID: <15290.c217645653@nixpkgs.nixlore.dev>
In-Reply-To: <15290@nixpkgs.nixlore.dev>
References: <15290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15290#issuecomment-217645653
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More importantly, weston fails to build

> configure: error: Package requirements (freerdp >= 1.1.0) were not met:
> No package 'freerdp' found
> Consider adjusting the PKG_CONFIG_PATH environment variable if you
> installed software in a non-standard prefix.
> Alternatively, you may set the environment variables RDP_COMPOSITOR_CFLAGS
> and RDP_COMPOSITOR_LIBS to avoid the need to call pkg-config.
> See the pkg-config man page for more details.
> builder for ‘/nix/store/jamzdmjnj1wxqmpwcrpcfcvkz1irgxr1-weston-1.10.0.drv’ failed with exit code 1

Could it be related (I'm thinking it's not ...)?

EDIT: posting race condition, heh
