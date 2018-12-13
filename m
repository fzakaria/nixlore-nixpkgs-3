From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Terraform 0.12.0-alpha2
Date: Thu, 13 Dec 2018 22:43:39 +0000
Message-ID: <50781.c447148129@nixpkgs.nixlore.dev>
In-Reply-To: <50781@nixpkgs.nixlore.dev>
References: <50781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50781#issuecomment-447148129
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it intentional that `nix-env -u` switches me from terraform 0.11 to this pre-release package?

That's how Nix version comparison works, but that's probably not
intentional. I believe, the pre-release package should have been given a
distinct name (e.g., `terraform-unstable`).
