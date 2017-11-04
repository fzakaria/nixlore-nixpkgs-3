From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] statsd: repackage with node2nix
Date: Sat, 04 Nov 2017 09:50:46 +0000
Message-ID: <31235.c341884632@nixpkgs.nixlore.dev>
In-Reply-To: <31235@nixpkgs.nixlore.dev>
References: <31235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31235#issuecomment-341884632
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fast-cli` breaks, however it breaks as well when running `nix-build -A fast-cli` on master without my change, so this seems unrelated.
