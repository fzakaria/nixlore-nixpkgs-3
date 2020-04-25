From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: add trust paths
Date: Sat, 25 Apr 2020 17:53:23 +0000
Message-ID: <86011.c619417064@nixpkgs.nixlore.dev>
In-Reply-To: <86011@nixpkgs.nixlore.dev>
References: <86011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86011#issuecomment-619417064
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Arch](https://www.archlinux.org/packages/core/x86_64/libp11-kit/) seems to use:
`p11_trust_paths=/etc/ca-certificates/trust-source:/usr/share/ca-certificates/trust-source`
