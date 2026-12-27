From: "fk29g" <fk29g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onlykey-cli: disable pythonMetadataCheckPhase to fix build
Date: Sun, 27 Dec 2026 19:21:12 +0000
Message-ID: <607423.c8128453564@nixpkgs.nixlore.dev>
In-Reply-To: <607423@nixpkgs.nixlore.dev>
References: <607423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607423#issuecomment-8128453564
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Marked broken?

I believe it's because python3Packages.ecdsa is marked as insecure.
