From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add custom bluetooth configuration (bluez)
Date: Sun, 13 Nov 2016 11:23:29 +0000
Message-ID: <20377.c260180163@nixpkgs.nixlore.dev>
In-Reply-To: <20377@nixpkgs.nixlore.dev>
References: <20377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20377#issuecomment-260180163
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you would need to extend the bluetooth service to support passing additional config options.
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/hardware/bluetooth.nix
