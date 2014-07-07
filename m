From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dhcpcd: Add an explicit interfaces option
Date: Mon, 07 Jul 2014 22:19:27 +0000
Message-ID: <3200.c48249023@nixpkgs.nixlore.dev>
In-Reply-To: <3200@nixpkgs.nixlore.dev>
References: <3200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3200#issuecomment-48249023
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How many more options like this exists for dhcpcd? I know there is a `ignoredInterfaces` option, so adding `allowInterfaces` brings "symmetry". But on the other hand, it's easy to do this with extraConfig.

I'm still unsure how "involved" nixos modules should be in service config files, at least when using extraConfig is straight forward.
