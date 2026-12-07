From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bifroest: init at 1.1.6, nixos/bifroest: init
Date: Mon, 07 Dec 2026 15:53:34 +0000
Message-ID: <585575.rc4827954753@nixpkgs.nixlore.dev>
In-Reply-To: <585575.r6224516939@nixpkgs.nixlore.dev>
References: <585575@nixpkgs.nixlore.dev> <585575.r6224516939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585575#discussion_r4827954753
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207155334.xq7WpVSfgldQBT2LY9ASXwqV7bP6lmc7JmiNwPHGwuE@z>

> diff --git a/pkgs/by-name/bi/bifroest/0001-relax-tool-version-check.patch b/pkgs/by-name/bi/bifroest/0001-relax-tool-version-check.patch

I have been unable to build a go-licenses that declares its version correctly. Thus, we skip the third inspection check.
