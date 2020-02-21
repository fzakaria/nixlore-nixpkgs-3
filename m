From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargo: handle custom Cargo.lock patchfiles with validation
Date: Fri, 21 Feb 2020 22:40:23 +0000
Message-ID: <80262.c589867110@nixpkgs.nixlore.dev>
In-Reply-To: <80262@nixpkgs.nixlore.dev>
References: <80262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80262#issuecomment-589867110
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated with a fix for `sourceRoots` that are more than 1 dir deep; other packages appear to still build just fine:

@GrahamcOfBorg build railcar rink cargo-make crosvm
