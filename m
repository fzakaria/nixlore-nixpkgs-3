From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strip setup hook: Strip using --strip-unneeded instead of --strip-debug.
Date: Mon, 22 Jul 2019 07:16:37 +0000
Message-ID: <64540.c513670791@nixpkgs.nixlore.dev>
In-Reply-To: <64540@nixpkgs.nixlore.dev>
References: <64540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64540#issuecomment-513670791
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverted in 835f6b67bf65545db0259b6261aaae5a890be51f because this broke the bootstrapping of Darwin. Feel free to open a PR again but make sure the issue is solved or that its mentioned that it broke the bootstrapping.
