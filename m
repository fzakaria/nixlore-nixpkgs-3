From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nscd: be more specific in the nscd.enable description on what breaks
Date: Sat, 25 Apr 2020 16:37:27 +0000
Message-ID: <86010.c619406442@nixpkgs.nixlore.dev>
In-Reply-To: <86010@nixpkgs.nixlore.dev>
References: <86010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86010#issuecomment-619406442
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see the description mostly as a way to further discourage people to disable this. The default is to enable this, people disabling it will eventually read the description and don't disable it ;-)

@dasJ if I understood the NSS NixOS module properly, there also should assertions failing when any NSS module except the systemd one is enabled, but nscd disabled, right?
