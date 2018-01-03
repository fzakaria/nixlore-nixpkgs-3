From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build error for llvm_5 on NixOS (unstable)
Date: Wed, 03 Jan 2018 18:20:57 +0000
Message-ID: <33369.c355086339@nixpkgs.nixlore.dev>
In-Reply-To: <33369@nixpkgs.nixlore.dev>
References: <33369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33369#issuecomment-355086339
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be best if that derivation **only** built manpages (cheaply).  Then we would add it to Hydra jobs, and you'd get both from cache.
