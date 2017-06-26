From: "MrSorcus" <MrSorcus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to override Wireguard unit?
Date: Mon, 26 Jun 2017 00:00:53 +0000
Message-ID: <26801.c310937229@nixpkgs.nixlore.dev>
In-Reply-To: <26801@nixpkgs.nixlore.dev>
References: <26801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26801#issuecomment-310937229
X-GitHub-Login: MrSorcus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If i want use wireguard with my own systemd unit, i can comment [this line](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/wireguard.nix#L227) and use new unit from systemd.services.wireguard? Right?
