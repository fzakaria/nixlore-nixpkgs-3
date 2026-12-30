From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: Implement automatic DTB selection on boot
Date: Wed, 30 Dec 2026 13:19:37 +0000
Message-ID: <608396.c8222182851@nixpkgs.nixlore.dev>
In-Reply-To: <608396@nixpkgs.nixlore.dev>
References: <608396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608396#issuecomment-8222182851
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230131937.n3d7SotyyjeasFCPnM68aF1Q3K1viVsKN7tulwZUPx0@z>

I can split PR onto at least two (stubble packaging + systemd-boot integration)

Luckily today there's a chance that I will get working secureboot support on my laptop and will be able to test secureboot path

I'd also try to integrate automatic dtb loading into lanzaboote or limine
