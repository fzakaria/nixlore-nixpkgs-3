From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/60] mate: 1.20 -> 1.22
Date: Tue, 23 Apr 2019 00:13:09 +0000
Message-ID: <59966.c485595603@nixpkgs.nixlore.dev>
In-Reply-To: <59966@nixpkgs.nixlore.dev>
References: <59966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59966#issuecomment-485595603
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently kio-extras fails to build on master (https://hydra.nixos.org/job/nixpkgs/trunk/kdeApplications.kio-extras.x86_64-linux), and `services.xserver.desktopEnvironment.mate.enable` depends on it, so trying to test it with this option enabled fails. Would be a good idea to fix kio-extras.

I am not seeing how MATE depends on `kio-extras`. What depends on it seems to be `plasma5`.
