From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/prometheus-*-exporters: minor fixes
Date: Fri, 06 Mar 2020 14:55:17 +0000
Message-ID: <81854.c595803935@nixpkgs.nixlore.dev>
In-Reply-To: <81854@nixpkgs.nixlore.dev>
References: <81854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81854#issuecomment-595803935
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@WilliButz I realized that 20.03 has the older version of the SNMP exporter so now the module options mismatch those of the package. Should we revert 6673c4f5ff2464dc25e5c1e80f751e0868eaa71b or backport bd3319d28c43580c74839a10dca5d348cc3e0b29?
