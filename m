From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overriding (Haskell) packages repeatedly is surprising and non-modular
Date: Thu, 14 Jun 2018 16:10:16 +0000
Message-ID: <25887.c397350669@nixpkgs.nixlore.dev>
In-Reply-To: <25887@nixpkgs.nixlore.dev>
References: <25887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25887#issuecomment-397350669
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, this was a duplicate of #26561. See there for discussion on how to work around this with `override`, and how `extend` needs to be fixed.
