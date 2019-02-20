From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't remove channel with nix-channel
Date: Wed, 20 Feb 2019 17:59:16 +0000
Message-ID: <54313.c465688172@nixpkgs.nixlore.dev>
In-Reply-To: <54313@nixpkgs.nixlore.dev>
References: <54313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54313#issuecomment-465688172
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you executed the original `nix-channel --add` as root.  Did you also check `nix-channel --list` as root?  (I remember being confused by this at first)
