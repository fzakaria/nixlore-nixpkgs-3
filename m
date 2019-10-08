From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drone-cli: 0.8.6 -> 1.2.0
Date: Tue, 08 Oct 2019 12:52:45 +0000
Message-ID: <70540.c539498343@nixpkgs.nixlore.dev>
In-Reply-To: <70540@nixpkgs.nixlore.dev>
References: <70540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70540#issuecomment-539498343
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the version is compile in via extra build flag: https://github.com/drone/drone-cli/blob/b9b41aadd0c9e816ac0a5eb54fc486717b7349e8/.drone.sh

We can probably add this via the [`buildFlagsArray`](https://nixos.org/nixpkgs/manual/#build-phase).
