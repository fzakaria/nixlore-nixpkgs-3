From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Haskell: Added haskellPackages.shellFor
Date: Fri, 09 Mar 2018 16:03:50 +0000
Message-ID: <36393.c371855722@nixpkgs.nixlore.dev>
In-Reply-To: <36393@nixpkgs.nixlore.dev>
References: <36393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36393#issuecomment-371855722
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco I'd do a warning, but this shouldn't be an errror. It's quite normal to fork a dependency that your other dependencies also depend on.
