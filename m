From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] taskell: 1.7.3 -> 1.9.3
Date: Wed, 08 Jan 2020 20:57:11 +0000
Message-ID: <77315.c572253371@nixpkgs.nixlore.dev>
In-Reply-To: <77315@nixpkgs.nixlore.dev>
References: <77315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77315#issuecomment-572253371
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bummer re:darwin failure (fails to build haskell `tz`, see builder logs), as taskell previously was building successfully: https://hydra.nixos.org/build/109464110 .  Don't know how important this is to Darwin folks but seemed worth mentioning, at least :).
