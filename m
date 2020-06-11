From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Some systemd fixes revolving dbus and socket activation of systemd services
Date: Thu, 11 Jun 2020 15:58:33 +0000
Message-ID: <88158.r429059891@nixpkgs.nixlore.dev>
In-Reply-To: <88158@nixpkgs.nixlore.dev>
References: <88158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88158#pullrequestreview-429059891
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me - it appears to fix the network loss on nixos-rebuild.

I'll let someone else with a little more knowledge on systemd merge though.

Probably should be backported to nixos-20.03.

Reviewed-by: matthewbauer <matthewbauer@users.noreply.github.com>
