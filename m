From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: network-manager: missing directory in etc
Date: Sun, 12 Apr 2015 15:40:54 +0000
Message-ID: <7338.c92082243@nixpkgs.nixlore.dev>
In-Reply-To: <7338@nixpkgs.nixlore.dev>
References: <7338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7338#issuecomment-92082243
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you enable it in configuration.nix like this?

`networking.networkmanager.enable = true;`

Or did you install it with nix-env? The latter is unsupported, AFAIK.
