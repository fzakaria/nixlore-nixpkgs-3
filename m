From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash vs bashInteractive not discoverable
Date: Tue, 09 Apr 2019 14:17:13 +0000
Message-ID: <59209.c481271052@nixpkgs.nixlore.dev>
In-Reply-To: <59209@nixpkgs.nixlore.dev>
References: <59209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59209#issuecomment-481271052
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I set `SHELL=${pkgs.bash}` somewhere in a module where I shouldn't have. `nix run` appends a PATH with the correct bash, so the one that is downloaded is not used.
