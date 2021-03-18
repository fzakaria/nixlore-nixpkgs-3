From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] display-manager: systemd-udev-settle serves no purpose, boot 10% faster
Date: Thu, 18 Mar 2021 10:09:18 +0000
Message-ID: <25311.c801794993@nixpkgs.nixlore.dev>
In-Reply-To: <25311@nixpkgs.nixlore.dev>
References: <25311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25311#issuecomment-801794993
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting `open /dev/dri/card0: No such file or directory` on 20.09 but it works on 21.03 (da32a988efd), are we missing a backport?

EDIT: see https://github.com/NixOS/nixpkgs/issues/73095#issuecomment-801802631
