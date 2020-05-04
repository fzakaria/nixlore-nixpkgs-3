From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replacing modules
Date: Mon, 04 May 2020 21:08:44 +0000
Message-ID: <22764.c623706938@nixpkgs.nixlore.dev>
In-Reply-To: <22764@nixpkgs.nixlore.dev>
References: <22764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22764#issuecomment-623706938
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that with https://github.com/NixOS/nixpkgs/pull/76857 `disabledModules` now works recursively, meaning any `imports` by any disabled modules are ignored.
