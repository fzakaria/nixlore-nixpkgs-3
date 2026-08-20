From: "cybervulture" <cybervulture@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declare Syncthing GUI password option
Date: Thu, 20 Aug 2026 04:25:13 +0000
Message-ID: <85336.c5351343440@nixpkgs.nixlore.dev>
In-Reply-To: <85336@nixpkgs.nixlore.dev>
References: <85336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85336#issuecomment-5351343440
X-GitHub-Login: cybervulture
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been reading through this issue, the associated PR [#446197](https://github.com/NixOS/nixpkgs/pull/446197) and the preceding PR's that led to it and I just wanted to confirm that current functionality requires a plaintext password be passed by a secret manager like SOPS. I've been trying to get a pre-hashed password from SOPS to work and have had no luck so far.
