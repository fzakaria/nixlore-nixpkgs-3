From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffsend: init at 0.2.36
Date: Mon, 18 Mar 2019 01:55:58 +0000
Message-ID: <57776.c473742362@nixpkgs.nixlore.dev>
In-Reply-To: <57776@nixpkgs.nixlore.dev>
References: <57776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57776#issuecomment-473742362
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I checked another Rust package (`cargo-tree`) and it has the exact same error with ofBorg's Darwin build as this one (https://github.com/NixOS/nixpkgs/runs/77715402). I guess that's just a problem in general with the sandboxed darwin builds of Rust packages.
