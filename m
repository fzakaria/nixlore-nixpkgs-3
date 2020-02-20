From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs: add override/merging capabilities from the module system to the `nixpkgs.config` option
Date: Thu, 20 Feb 2020 01:31:48 +0000
Message-ID: <80582.r361558941@nixpkgs.nixlore.dev>
In-Reply-To: <80582@nixpkgs.nixlore.dev>
References: <80582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80582#pullrequestreview-361558941
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know that this change is rather hacky, but IMHO it's the simplest solution to enable module-system features in `nixpkgs.config` without breaking too much existing code. If you know better approaches or found some edge-cases that break with this patch, please let me know, I'm happy to take a look at this (and probably fix those), but please take a look at the commit-message first, I may have thought about your issue already.

@Infinisil you're one of the folks where I know for sure that they know fairly much about the module-system, so I hope it's okay that I requested a review from you here as well :)
