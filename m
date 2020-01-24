From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xfce: use sessionPackages
Date: Fri, 24 Jan 2020 17:11:38 +0000
Message-ID: <78421.c578218626@nixpkgs.nixlore.dev>
In-Reply-To: <78421@nixpkgs.nixlore.dev>
References: <78421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78421#issuecomment-578218626
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth The main benefit is reducing the NixOS modules in favour of upstream solutions, just like we do with tmpfiles.d, systemd services and so on.
