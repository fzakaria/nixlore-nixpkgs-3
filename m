From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] yosys: use external abc and simplify derivation
Date: Sat, 01 Feb 2020 12:41:59 +0000
Message-ID: <79007.c581026717@nixpkgs.nixlore.dev>
In-Reply-To: <79007@nixpkgs.nixlore.dev>
References: <79007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79007#issuecomment-581026717
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yosys is designed to be used with a specific pinned version of ABC, so this isn't a good idea unless the ABC package is going to be kept at that same version.

Edit: Ah, I see there's already a check for that in place. Never mind then!
