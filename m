From: "jafonsor" <jafonsor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Connection editor does not open in Plasma
Date: Sun, 30 Sep 2018 20:31:01 +0000
Message-ID: <41494.c425749651@nixpkgs.nixlore.dev>
In-Reply-To: <41494@nixpkgs.nixlore.dev>
References: <41494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41494#issuecomment-425749651
X-GitHub-Login: jafonsor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi. I the same problem, after I added `networking.networkmanager.enable = true;` to the `configuration.nix`. It got solved when I installed `plasma-nm`.
