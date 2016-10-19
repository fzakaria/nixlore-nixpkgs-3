From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing default profile in a fresh install of 16.09
Date: Wed, 19 Oct 2016 21:40:51 +0000
Message-ID: <19537.c254949219@nixpkgs.nixlore.dev>
In-Reply-To: <19537@nixpkgs.nixlore.dev>
References: <19537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19537#issuecomment-254949219
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should get created when you install something "into the profile". I'm not certain that adding some empty directories would really improve the situation.

It's really a nix "issue", not nixos specific and not root-specific.
