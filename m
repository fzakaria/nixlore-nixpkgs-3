From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] callCabal2nix: Passthru deriver
Date: Thu, 09 Aug 2018 19:22:46 +0000
Message-ID: <44356.c411868354@nixpkgs.nixlore.dev>
In-Reply-To: <44356@nixpkgs.nixlore.dev>
References: <44356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44356#issuecomment-411868354
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> since it evaluates to a path of a .drv file in the nix store.

That's not true. It evaluates to a directory whose only contents are a `default.nix` file
