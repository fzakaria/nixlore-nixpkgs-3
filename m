From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd.network.dhcpNetworks: init nixos option
Date: Wed, 06 Nov 2019 00:49:16 +0000
Message-ID: <72044.c550090436@nixpkgs.nixlore.dev>
In-Reply-To: <72044@nixpkgs.nixlore.dev>
References: <72044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72044#issuecomment-550090436
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `useNetworkd` is still marked as experimental, and defaulting to dhcp on a lot of interfaces leads to multiple problems, as explained in #71790 and linked issues.

Yep, in fact, I think I can now get rid of a couple of `linkConfig.Unmanaged` for docker and virbr, now.
Thanks, for your work on this! @flokli
