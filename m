From: "seagreen" <seagreen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager and OpenVPN not working together
Date: Mon, 11 Aug 2014 14:28:03 +0000
Message-ID: <3539.c51787100@nixpkgs.nixlore.dev>
In-Reply-To: <3539@nixpkgs.nixlore.dev>
References: <3539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3539#issuecomment-51787100
X-GitHub-Login: seagreen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you talking about in the NetworkManager package? IRC directed me to [this line](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/networkmanager.nix#L202) so it looks like dbus is enabled there.
