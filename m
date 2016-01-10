From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Service starts before home directory is mounted
Date: Sun, 10 Jan 2016 18:21:51 +0000
Message-ID: <12281.c170377051@nixpkgs.nixlore.dev>
In-Reply-To: <12281@nixpkgs.nixlore.dev>
References: <12281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12281#issuecomment-170377051
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you set file Systems.<name?>.neededForBoot as true for your /home filesystem declaration  in configuration.nix?
https://nixos.org/nixos/options.html
