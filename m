From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The dbus pkg-config file points to a missing directory
Date: Sun, 01 Feb 2015 23:49:44 +0000
Message-ID: <6086.c72392038@nixpkgs.nixlore.dev>
In-Reply-To: <6086@nixpkgs.nixlore.dev>
References: <6086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6086#issuecomment-72392038
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, nix-shell without --pure is very open for impurities (such as dbus-tools in this case).
