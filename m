From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargo: handle custom Cargo.lock patchfiles with validation
Date: Mon, 17 Feb 2020 16:20:39 +0000
Message-ID: <80262.c587068995@nixpkgs.nixlore.dev>
In-Reply-To: <80262@nixpkgs.nixlore.dev>
References: <80262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80262#issuecomment-587068995
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested, fixes a problem with `src = ./.;` for me :+1:
