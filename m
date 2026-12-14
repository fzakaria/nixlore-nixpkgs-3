From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/incus/virtual-machine: drop qemuImage stub
Date: Mon, 14 Dec 2026 20:17:34 +0000
Message-ID: <602364.c7712583351@nixpkgs.nixlore.dev>
In-Reply-To: <602364@nixpkgs.nixlore.dev>
References: <602364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602364#issuecomment-7712583351
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it broke because the first attempt at marking the option config failed. In this case I'm just removing it completely.
