From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: taffybar-1.0.2: gcc command line is too long because of repeated flags
Date: Wed, 13 Jun 2018 19:58:30 +0000
Message-ID: <40013.c397065884@nixpkgs.nixlore.dev>
In-Reply-To: <40013@nixpkgs.nixlore.dev>
References: <40013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40013#issuecomment-397065884
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdorman @puffnfresh @PierreR 

A change has made it in to taffybar such that we no longer call in to hsc2hs in 2.1.2. Can any of you verify that this fixes the issue you mentioned here?
