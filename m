From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synergy: 1.8.8 -> 1.11.0
Date: Mon, 20 Jan 2020 14:02:01 +0000
Message-ID: <77761.c576287470@nixpkgs.nixlore.dev>
In-Reply-To: <77761@nixpkgs.nixlore.dev>
References: <77761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77761#issuecomment-576287470
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch for Darwin no longer applies. Could you check if it still looks necessary, and either update it or delete it? If we can’t figure out how to actually build this on Darwin that’s okay, but we should at least get beyond patchPhase.
