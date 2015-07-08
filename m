From: "Havvy" <Havvy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rustc: 1.0.0 -> 1.1.0
Date: Wed, 08 Jul 2015 12:36:32 +0000
Message-ID: <8668.c119560348@nixpkgs.nixlore.dev>
In-Reply-To: <8668@nixpkgs.nixlore.dev>
References: <8668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8668#issuecomment-119560348
X-GitHub-Login: Havvy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of removing `1.0.0.nix` and adding `1.1.0.nix`, can you just name the file to `stable.nix` or possibly `default.nix`?

Furthermore, I didn't see that this was here, so I made a PR (#8701) myself that included various comments for how to update the rustc snapshot information. Can you perhaps merge those comments into your PR?
