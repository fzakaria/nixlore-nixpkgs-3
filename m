From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Improvements to the NixOS Hardened Profile
Date: Fri, 03 Apr 2020 22:38:38 +0000
Message-ID: <73763.c608740139@nixpkgs.nixlore.dev>
In-Reply-To: <73763@nixpkgs.nixlore.dev>
References: <73763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73763#issuecomment-608740139
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I consider disabling the Nix sandbox by default dangerous and a huge impurity. Also, see https://github.com/NixOS/nix/pull/3006#pullrequestreview-266714555 why disabling the sandbox alltogether isn't really nice. With this PR merged, shouldn't Nix degrade gracefully?
