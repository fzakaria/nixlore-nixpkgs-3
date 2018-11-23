From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wpa_supplicant: copy sample config into output
Date: Fri, 23 Nov 2018 08:53:24 +0000
Message-ID: <50038.c441183271@nixpkgs.nixlore.dev>
In-Reply-To: <50038@nixpkgs.nixlore.dev>
References: <50038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50038#issuecomment-441183271
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just skimmed through the exemplary `wpa_supplicant.conf` and I'm not sure if we really want the entire configuration as default as it defines several `example` networks to show how to configure Wifi networks.

In case there's a use-case when you need some of the defaults I'd vote for patching this file and commenting out everything except the most sensitive values you may want to have as default :)
