From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helio-workstation: init at 2.2
Date: Mon, 22 Jul 2019 13:03:24 +0000
Message-ID: <65238.r264782294@nixpkgs.nixlore.dev>
In-Reply-To: <65238@nixpkgs.nixlore.dev>
References: <65238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65238#pullrequestreview-264782294
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you install the icons and desktop file at 
* https://github.com/helio-fm/helio-workstation/tree/2ed99a3369cfe8604f98ba8f84696d93881f44eb/Projects/Deployment/Linux/Debian/x64/usr/share

You'll need to patch the desktop file to use a nix store path.
