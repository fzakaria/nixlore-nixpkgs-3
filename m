From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellSrc2nix should not use substituters
Date: Tue, 06 Nov 2018 11:12:44 +0000
Message-ID: <49818.c436217261@nixpkgs.nixlore.dev>
In-Reply-To: <49818@nixpkgs.nixlore.dev>
References: <49818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49818#issuecomment-436217261
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can anyone explain the difference between these two options?

EDIT: Ah, the OP originally didn't link https://github.com/NixOS/nix/issues/1378#issue-227153092, which explains the difference.

I think we want *both*, not just `allowSubstitutes`.
