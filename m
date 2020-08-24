From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers can depend on arbitrary systemd services
Date: Mon, 24 Aug 2020 02:18:03 +0000
Message-ID: <82102.c678869002@nixpkgs.nixlore.dev>
In-Reply-To: <82102@nixpkgs.nixlore.dev>
References: <82102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82102#issuecomment-678869002
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it be better to make naming deterministic, such that `systemd.services.*.{requires,after}` can be used directly?
