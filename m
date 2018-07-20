From: "binarin" <binarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Modern RabbitMQ
Date: Fri, 20 Jul 2018 10:06:37 +0000
Message-ID: <34265.c406554800@nixpkgs.nixlore.dev>
In-Reply-To: <34265@nixpkgs.nixlore.dev>
References: <34265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34265#issuecomment-406554800
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated this patch without re-introducing version-selection logic described above, it's already too late.

This depends on:
- https://github.com/NixOS/nixpkgs/pull/43817
- https://github.com/NixOS/nixpkgs/pull/43812

`ps` with `systemd` support is now required because of https://github.com/rabbitmq/rabbitmq-server/blob/7c941aff893c44355e3e892a43b80d20de171ac3/src/rabbit.erl#L415
