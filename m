From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix orca and re-add liblouis
Date: Wed, 24 Apr 2019 23:26:03 +0000
Message-ID: <60175.c486463542@nixpkgs.nixlore.dev>
In-Reply-To: <60175@nixpkgs.nixlore.dev>
References: <60175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60175#issuecomment-486463542
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, works with `strictDeps = false`.
Please backport 507873f352ef4c71a94fedb25b26e8c9a83bc111 to stable.
