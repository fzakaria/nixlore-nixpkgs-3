From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcWithHoogle fails with only null dependencies
Date: Mon, 08 Jan 2018 02:32:11 +0000
Message-ID: <33592.c355874389@nixpkgs.nixlore.dev>
In-Reply-To: <33592@nixpkgs.nixlore.dev>
References: <33592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33592#issuecomment-355874389
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This comes up especially when using `callCabal2nix` on a project with only core dependencies like `base` and `bytestring` which are `null` in `haskellPackages`.
