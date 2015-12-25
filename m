From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installation-cd-graphical: Enable the 'synaptics' touchpad driver
Date: Fri, 25 Dec 2015 20:23:49 +0000
Message-ID: <11936.c167261181@nixpkgs.nixlore.dev>
In-Reply-To: <11936@nixpkgs.nixlore.dev>
References: <11936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11936#issuecomment-167261181
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jgeerds you can always genarate image with your settings with `cd nixpkgs/nixos; nix-build -A iso_graphical.x86_64-linux release.nix`
