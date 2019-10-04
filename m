From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to install systemctl service on nixos
Date: Fri, 04 Oct 2019 22:49:58 +0000
Message-ID: <70437.c538584195@nixpkgs.nixlore.dev>
In-Reply-To: <70437@nixpkgs.nixlore.dev>
References: <70437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70437#issuecomment-538584195
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you will want to modify your systemd services through nixos modules (configuration.nix). unfortunately, interos doesn't exist yet as a module. Soundsl ike a good use case to add it though... Unfortunately it doesn't exist yet as a package either
