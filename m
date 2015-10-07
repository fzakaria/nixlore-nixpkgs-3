From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl-1.0.1p: can't apply darwin-arch.patch
Date: Wed, 07 Oct 2015 14:24:16 +0000
Message-ID: <10269.c146209838@nixpkgs.nixlore.dev>
In-Reply-To: <10269@nixpkgs.nixlore.dev>
References: <10269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10269#issuecomment-146209838
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, my bad, on Darwin it is twice in build-time closure (adding `--argstr system x86_64-darwin`).
