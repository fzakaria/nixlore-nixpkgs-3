From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: build NixOS/Nixpkgs manuals
Date: Wed, 05 Aug 2020 23:59:48 +0000
Message-ID: <88488.c669605282@nixpkgs.nixlore.dev>
In-Reply-To: <88488@nixpkgs.nixlore.dev>
References: <88488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88488#issuecomment-669605282
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that the install-nix-action is much faster using the full clone / git diff action is the bottleneck. May as well just run the build anyway.
