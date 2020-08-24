From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vpn-slice: init at 0.14
Date: Mon, 24 Aug 2020 09:32:37 +0000
Message-ID: <87256.c679018725@nixpkgs.nixlore.dev>
In-Reply-To: <87256@nixpkgs.nixlore.dev>
References: <87256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87256#issuecomment-679018725
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh there is no special way to modify it, what you have done is a perfectly fine way with setting the mode accordingly. Another way would be maybe to wrap the program to copy the /etc/hosts before running and restoring it after running. But that should not happen generally in the package since nix packages can also be used outside of NixOS
