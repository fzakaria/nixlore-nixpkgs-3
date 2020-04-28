From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gargoyle: 2018.10.06 -> 2019.01.01
Date: Tue, 28 Apr 2020 22:36:43 +0000
Message-ID: <85576.c620891507@nixpkgs.nixlore.dev>
In-Reply-To: <85576@nixpkgs.nixlore.dev>
References: <85576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85576#issuecomment-620891507
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should always try to build it locally via ``nix-build -A gargoyle`` before pushing a PR. saves everyone time. And if you can't for some reason, then mark your PR as draft and ask OfBorg (i.e. GrahamcOfBorg like I did above) to build your package, though it's nice to limit your builds due to OfBorg being a shared resource.
