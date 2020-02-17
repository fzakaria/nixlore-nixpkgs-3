From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pymetno: init at 0.5.0
Date: Mon, 17 Feb 2020 03:06:42 +0000
Message-ID: <78132.c586798725@nixpkgs.nixlore.dev>
In-Reply-To: <78132@nixpkgs.nixlore.dev>
References: <78132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78132#issuecomment-586798725
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't currently see it in nixpkgs.

I would be okay with doing `pythonImportsCheck` on the majority of importable modules. Just want to ensure that it's actually usable when doing dependency bumps. Unit tests are much more preferable as they give some notion of correctness.
