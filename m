From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merging x-updates
Date: Thu, 09 May 2013 11:44:16 +0000
Message-ID: <490.c17660254@nixpkgs.nixlore.dev>
In-Reply-To: <490@nixpkgs.nixlore.dev>
References: <490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490#issuecomment-17660254
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be fine, at least in master https://github.com/vcunat/nixpkgs/commit/84d2272647ba272067d7286e7273e46fac0cf49f

But you're right that merging master afterwards into x-updates also pulls this revert "change" :-) But I don't think we will do that... it will be enough to agree on some solution, then revert the revert and add the changes on top.
