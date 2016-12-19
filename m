From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install google-fonts: hash mismatch
Date: Mon, 19 Dec 2016 20:17:14 +0000
Message-ID: <20282.c268066924@nixpkgs.nixlore.dev>
In-Reply-To: <20282@nixpkgs.nixlore.dev>
References: <20282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20282#issuecomment-268066924
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're getting a bit off-topic, but for `nixos-rebuild` the **root**'s channels are what you should look at, e.g. `sudo nix-channel --list`.  In the manual that's signified as the command lines starting by `#`; I'm not sure if there's some explicit statement.
