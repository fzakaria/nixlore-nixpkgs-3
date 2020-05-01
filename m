From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: to-do list of potentially out-dated overrides
Date: Fri, 01 May 2020 20:27:20 +0000
Message-ID: <86500.c622553533@nixpkgs.nixlore.dev>
In-Reply-To: <86500@nixpkgs.nixlore.dev>
References: <86500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86500#issuecomment-622553533
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Overrides with Invalid URLs

- [ ] https://github.com/NixOS/nixpkgs/blob/4b942e88cb4907037912b63aa030169bca95bc5e/pkgs/development/haskell-modules/configuration-common.nix#L326 warning: https://github.com/chrisdone/lucid/issues/25 Error when calling the API: | HTTP call failed: 410 - "Gone" | "{\"message\":\"Issues are disabled for this repo\",\"documentation_url\":\"https://developer.github.com/v3/issues/\"}"
- [ ] https://github.com/NixOS/nixpkgs/blob/4b942e88cb4907037912b63aa030169bca95bc5e/pkgs/development/haskell-modules/configuration-common.nix#L393 warning: https://github.com/eli-frey/cmdtheline/issues/28 Error when calling the API: | Could not find the indicated url. | It's possible that you have mistyped the URL | If not, this URL likely points to a private repository and you need to be authenticated to query its issues. | You might want to provide a github API key with the --issuetracker-githubkey option. | See https://github.com/guibou/krank/blob/master/docs/Checkers/IssueTracker.md#private-repositories
- [ ] https://github.com/NixOS/nixpkgs/blob/4b942e88cb4907037912b63aa030169bca95bc5e/pkgs/development/haskell-modules/configuration-common.nix#L762 warning: https://github.com/bmillwood/applicative-quoters/issues/6 Error when calling the API: | HTTP call failed: 410 - "Gone" | "{\"message\":\"Issues are disabled for this repo\",\"documentation_url\":\"https://developer.github.com/v3/issues/\"}"
- [ ] https://github.com/NixOS/nixpkgs/blob/4b942e88cb4907037912b63aa030169bca95bc5e/pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix#L49 warning: https://github.com/bmillwood/applicative-quoters/issues/6 Error when calling the API: | HTTP call failed: 410 - "Gone" | "{\"message\":\"Issues are disabled for this repo\",\"documentation_url\":\"https://developer.github.com/v3/issues/\"}"
- [ ] https://github.com/NixOS/nixpkgs/blob/4b942e88cb4907037912b63aa030169bca95bc5e/pkgs/development/haskell-modules/configuration-nix.nix#L168 warning: https://github.com/NixOS/cabal2nix/issues/136 and https://github.com/NixOS/cabal2nix/issues/216 Error when calling the API: | Could not find the indicated url. | It's possible that you have mistyped the URL | If not, this URL likely points to a private repository and you need to be authenticated to query its issues. | You might want to provide a github API key with the --issuetracker-githubkey option. | See https://github.com/guibou/krank/blob/master/docs/Checkers/IssueTracker.md#private-repositories
