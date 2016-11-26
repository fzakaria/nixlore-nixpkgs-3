From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow root login with password into installation image
Date: Sat, 26 Nov 2016 16:05:49 +0000
Message-ID: <20718.c263071161@nixpkgs.nixlore.dev>
In-Reply-To: <20718@nixpkgs.nixlore.dev>
References: <20718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20718#issuecomment-263071161
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/profiles/installation-device.nix#L48

line 49 enables the service, and 50 disables automatic startup
