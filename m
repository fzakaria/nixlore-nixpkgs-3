From: "vpayno" <vpayno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: aggregateModules fails when external kernel modules lack .ko.cer files
Date: Fri, 18 Dec 2026 05:03:39 +0000
Message-ID: <575192.c7830840345@nixpkgs.nixlore.dev>
In-Reply-To: <575192@nixpkgs.nixlore.dev>
References: <575192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575192#issuecomment-7830840345
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218050339.EIpj-Um7c8HhZTPGW-6oH5gXnCiC6MsuRi_jhoz8Ey8@z>

VMware draft PR: https://github.com/NixOS/nixpkgs/pull/604063

How do we run two module_installs for 2 directories/modules?

vmnet and vmmon are in two separate directories, vmnet-only and vmmon-only.

I can build one or the other, but not both.
