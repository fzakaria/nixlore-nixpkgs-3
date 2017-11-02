From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goDeps: support fetchFromGitHub to fetch Go libs
Date: Thu, 02 Nov 2017 13:43:02 +0000
Message-ID: <19311.c341424514@nixpkgs.nixlore.dev>
In-Reply-To: <19311@nixpkgs.nixlore.dev>
References: <19311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19311#issuecomment-341424514
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kamilchm yes, the schemaVersion would be on the top of deps.nix and be bumped when backward-incompatible changes are introduced.
