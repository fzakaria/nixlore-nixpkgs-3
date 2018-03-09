From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Haskell: Added haskellPackages.shellFor
Date: Fri, 09 Mar 2018 00:54:43 +0000
Message-ID: <36393.c371676937@nixpkgs.nixlore.dev>
In-Reply-To: <36393@nixpkgs.nixlore.dev>
References: <36393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36393#issuecomment-371676937
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 I think it would suffice to simply leave a warning about that case. But a more comprehensive solution would be nice :) I just wouldn't want certain packages to be not built without the user having any idea why, so I think I'd rather see that case become an error than have it handled implicitly.
