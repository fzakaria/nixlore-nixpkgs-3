From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] forgejo: refactor to ease overriding
Date: Mon, 28 Dec 2026 20:50:38 +0000
Message-ID: <340059.c8163904798@nixpkgs.nixlore.dev>
In-Reply-To: <340059@nixpkgs.nixlore.dev>
References: <340059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340059#issuecomment-8163904798
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's been more than 2 years since this PR was NACKed and closed, but we just merged #604233, which should cover most override use-cases via `finalAttrs`, which `buildGoModule` did not yet support back then.
