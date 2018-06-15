From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcompris: 0.90 -> 0.91
Date: Fri, 15 Jun 2018 21:32:35 +0000
Message-ID: <42013.c397747770@nixpkgs.nixlore.dev>
In-Reply-To: <42013@nixpkgs.nixlore.dev>
References: <42013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42013#issuecomment-397747770
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nlewo You need to install the build result with `nix-env -i ./result`. This way it works for me. (edit: Actually that's documented inside the nixpkgs manual, this is a limitation of qt)
