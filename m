From: "pschuprikov" <pschuprikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simutrans: 120.2.2 -> 120.4.1
Date: Sat, 21 Mar 2020 13:39:14 +0000
Message-ID: <83022.c602044709@nixpkgs.nixlore.dev>
In-Reply-To: <83022@nixpkgs.nixlore.dev>
References: <83022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83022#issuecomment-602044709
X-GitHub-Login: pschuprikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The startup script always sets `use_workdir`

Thanks! It made me check what `nixpkgs-review` did. Turns out it has't included `simultrans` into the `nix-shell`. Everything works runs just fine now, thanks for the build fix!
