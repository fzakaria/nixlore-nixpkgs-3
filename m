From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker: explicitly load kernel modules
Date: Fri, 17 Jul 2020 04:40:46 +0000
Message-ID: <76487.c659844763@nixpkgs.nixlore.dev>
In-Reply-To: <76487@nixpkgs.nixlore.dev>
References: <76487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76487#issuecomment-659844763
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would add at least bridges. I have not seen docker seen using tun/tap/macvlan in the common case.
