From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Networkmanager: rename service to match upstream
Date: Thu, 03 Jan 2019 19:12:29 +0000
Message-ID: <51382.c451246224@nixpkgs.nixlore.dev>
In-Reply-To: <51382@nixpkgs.nixlore.dev>
References: <51382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51382#issuecomment-451246224
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would keeping the legacy service name fix the transition issue? `ln -s $out/etc/systemd/system/NetworkManager.service  $out/etc/systemd/system/network-manager.service`

Anyway, even if this does not work, I would just merge this. It is not that bad.
