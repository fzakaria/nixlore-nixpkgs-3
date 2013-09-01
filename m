From: "Phreedom" <Phreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager: on some setups, dbus-launch needs to be exported
Date: Sun, 01 Sep 2013 11:43:37 +0000
Message-ID: <894.c23623350@nixpkgs.nixlore.dev>
In-Reply-To: <894@nixpkgs.nixlore.dev>
References: <894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/894#issuecomment-23623350
X-GitHub-Login: Phreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it works in such a setup, so this probably means that networkmanagement is installed via nix-env but without a proper kde wrapper, or fails due to non-matching system kde
