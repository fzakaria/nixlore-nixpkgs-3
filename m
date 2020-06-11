From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: terraform-provider-aws 1.60.0
Date: Thu, 11 Jun 2020 19:20:12 +0000
Message-ID: <58364.c642880540@nixpkgs.nixlore.dev>
In-Reply-To: <58364@nixpkgs.nixlore.dev>
References: <58364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58364#issuecomment-642880540
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is about migrating deployment state from `terraform-provider-aws-1.x` to `2.x`.

nixpkgs is now at `2.65.0`, and the tooling doesn't really allow multiple versions.

You're probably much better helped with temporarily downloading an old version of the provider as described in https://github.com/NixOS/nixpkgs/issues/58364#issuecomment-484214485, and then migrate to one provided via nixpkgs.
