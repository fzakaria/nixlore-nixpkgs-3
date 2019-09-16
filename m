From: "4levels" <4levels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Allow to override serviceConfig
Date: Mon, 16 Sep 2019 15:20:48 +0000
Message-ID: <41446.c531825810@nixpkgs.nixlore.dev>
In-Reply-To: <41446@nixpkgs.nixlore.dev>
References: <41446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41446#issuecomment-531825810
X-GitHub-Login: 4levels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @aszlig, I guess it's because I'm already setting the `systemd.services` key to a set of my own serviceConfigs, which I seem to be able to do only once.  If I omit the mkForce, I get the following error `The unique option `systemd.services.kibana.serviceConfig.ExecStart' is defined multiple times`.  The whole setup I have here is obviously far more complex (nixops, overlays, legacy versions of packages, etc. etc.), but I'm very happy I still managed ;-)
Thanks for your quick responses!
