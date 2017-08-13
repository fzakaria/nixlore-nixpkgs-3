From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gkrellm fails to install
Date: Sun, 13 Aug 2017 18:14:43 +0000
Message-ID: <28239.c322057777@nixpkgs.nixlore.dev>
In-Reply-To: <28239@nixpkgs.nixlore.dev>
References: <28239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28239#issuecomment-322057777
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~I can't reproduce that on the very same commit.  It might be triggered by the disabled sandboxing.~  Confirmed with sandboxing.  I tested wrong version (your *system* commit).  EDIT: it's the same on Hydra.nixos.org.
