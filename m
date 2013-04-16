From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Addded support for ./doc, ./lib files, added (pre|post)Install support.
Date: Tue, 16 Apr 2013 06:14:37 +0000
Message-ID: <466.c16428376@nixpkgs.nixlore.dev>
In-Reply-To: <466@nixpkgs.nixlore.dev>
References: <466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466#issuecomment-16428376
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good idea, I miss GHC's docs in my profile.

Isn't it better to symlink the directories rather than copy them? IMO they're in closure anyway, so it's a waste of space (until nix-store --optimize).
