From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Agda: 2.4.2.3 -> 2.5.1
Date: Mon, 23 May 2016 08:12:02 +0000
Message-ID: <15595.c220914195@nixpkgs.nixlore.dev>
In-Reply-To: <15595@nixpkgs.nixlore.dev>
References: <15595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15595#issuecomment-220914195
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for fixing, and sorry about not looking more carefully. How did the `postInstall` instructions ever get into that auto-generated file? I notice that other Agda versions also have those commands, but they're not in `configuration-common.nix`.
