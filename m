From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mscgen: fix build
Date: Mon, 20 Apr 2020 13:34:31 +0000
Message-ID: <85580.c616556849@nixpkgs.nixlore.dev>
In-Reply-To: <85580@nixpkgs.nixlore.dev>
References: <85580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85580#issuecomment-616556849
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `bison`, `pkg-config` and `flex` should go into `nativeBuildInputs` instead.

Thank you, fixed in 3a7dca99
