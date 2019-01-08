From: "Legogris" <Legogris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Networkmanager: rename service to match upstream
Date: Tue, 08 Jan 2019 18:45:01 +0000
Message-ID: <51382.c452407846@nixpkgs.nixlore.dev>
In-Reply-To: <51382@nixpkgs.nixlore.dev>
References: <51382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51382#issuecomment-452407846
X-GitHub-Login: Legogris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar 
> Would keeping the legacy service name fix the transition issue? ln -s $out/etc/systemd/system/NetworkManager.service $out/etc/systemd/system/network-manager.service

That sounds prudent to me, considering people might have started depending on the naming we are now reverting.
