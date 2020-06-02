From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: using namespaces/capabitilites to sandbox apps
Date: Tue, 02 Jun 2020 15:17:53 +0000
Message-ID: <25775.c637609720@nixpkgs.nixlore.dev>
In-Reply-To: <25775@nixpkgs.nixlore.dev>
References: <25775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25775#issuecomment-637609720
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have `systemd.services.<name>.confinement.enable` to chroot applications. Also we have enabled systemd's sandbox in many services. As such I would consider this as solved.
