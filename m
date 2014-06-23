From: "tailhook" <tailhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docker: update to version 1.0.1
Date: Mon, 23 Jun 2014 23:06:37 +0000
Message-ID: <3028.c46913712@nixpkgs.nixlore.dev>
In-Reply-To: <3028@nixpkgs.nixlore.dev>
References: <3028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3028#issuecomment-46913712
X-GitHub-Login: tailhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker I'm not sure what you mean. Probably I'm not supposed to make my own service units for docker in /etc/nixos/configuration.nix, right? So docker pretends for it's own module in `nixos/modules` which creates systemd units and adds "docker" group, right?
