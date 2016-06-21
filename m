From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add a module for Emacs daemon
Date: Tue, 21 Jun 2016 08:57:47 +0000
Message-ID: <16356.c227380913@nixpkgs.nixlore.dev>
In-Reply-To: <16356@nixpkgs.nixlore.dev>
References: <16356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16356#issuecomment-227380913
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rvl thank you very much for your proposal, I merged it. I only slightly changed it to take care of https://github.com/rvl/nixpkgs/commit/b9cf774a7f5bf45a927cb61133d21fbb4110075d#commitcomment-17946739. My only problem with this patch is that if `defaultEditor` is set to `false`, `EDITOR` is set to the empty string instead of being untouched.
