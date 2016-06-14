From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building wine now requires a custom gcc build
Date: Tue, 14 Jun 2016 23:51:32 +0000
Message-ID: <16235.c226050638@nixpkgs.nixlore.dev>
In-Reply-To: <16235@nixpkgs.nixlore.dev>
References: <16235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16235#issuecomment-226050638
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that's because there is no wineWow buildt by hydra? don't know if it would help and work to replace wrapCCMulti, by pkgsi683.gcc49
