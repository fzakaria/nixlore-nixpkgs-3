From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nicotine-plus: 1.4.1 -> unstable-2020-05-24
Date: Mon, 18 May 2020 22:55:53 +0000
Message-ID: <86683.c630477194@nixpkgs.nixlore.dev>
In-Reply-To: <86683@nixpkgs.nixlore.dev>
References: <86683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86683#issuecomment-630477194
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed with some cleanups and optimistically enabling `xvfb_run` on Darwin in the hopes that that will make the build and tests work (`xorg.xorgserver` is supported there, after all). Let's see what ofborg thinks of it.
