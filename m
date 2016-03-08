From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Okular now extremely slow at rendering EPUB documents
Date: Tue, 08 Mar 2016 17:29:07 +0000
Message-ID: <9644.c193879434@nixpkgs.nixlore.dev>
In-Reply-To: <9644@nixpkgs.nixlore.dev>
References: <9644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9644#issuecomment-193879434
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And indeed running the fast Okular (`/nix/store/ldw6mbpz0gkp63gaxq2zpknzvvb46zb8-okular-4.14.3`) with `LD_LIBRARY_PATH` set to Qt 4.8.7 (to be precise `/nix/store/msfjykq61a6mjj8sajaf896r98nk3nkp-qt-4.8.7/lib`) makes it slow :-)
