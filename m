From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/60] mate: 1.20 -> 1.22
Date: Mon, 22 Apr 2019 21:40:40 +0000
Message-ID: <59966.c485562383@nixpkgs.nixlore.dev>
In-Reply-To: <59966@nixpkgs.nixlore.dev>
References: <59966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59966#issuecomment-485562383
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently kio-extras fails to build on master (https://hydra.nixos.org/job/nixpkgs/trunk/kdeApplications.kio-extras.x86_64-linux), and `services.xserver.desktopEnvironment.mate.enable` depends on it, so trying to test it with this option enabled fails. Would be a good idea to fix kio-extras.
