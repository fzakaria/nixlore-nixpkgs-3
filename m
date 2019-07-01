From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: add mkUnset, mkOverrideUnset
Date: Mon, 01 Jul 2019 21:26:19 +0000
Message-ID: <63553.c507431935@nixpkgs.nixlore.dev>
In-Reply-To: <63553@nixpkgs.nixlore.dev>
References: <63553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63553#issuecomment-507431935
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil this is mostly useful for `attrsOf XXX` option types, which are easy to add new ones, but impossible to remove existing ones. Luckily we have `systemd.services.*.enable`, but we don't have `containers.*.enable` or `services.nginx.virtualHosts.*.enable`,
