From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers can depend on arbitrary systemd services
Date: Mon, 09 Mar 2020 09:10:12 +0000
Message-ID: <82102.c596411610@nixpkgs.nixlore.dev>
In-Reply-To: <82102@nixpkgs.nixlore.dev>
References: <82102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82102#issuecomment-596411610
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:-1: you can add more services by overriding the systemd service with `systemd.services.docker.requires = []`.
