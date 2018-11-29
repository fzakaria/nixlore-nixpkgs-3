From: "BrianHicks" <BrianHicks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcWithPackages does not properly install aeson
Date: Thu, 29 Nov 2018 13:30:44 +0000
Message-ID: <51227.c442834008@nixpkgs.nixlore.dev>
In-Reply-To: <51227@nixpkgs.nixlore.dev>
References: <51227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51227#issuecomment-442834008
X-GitHub-Login: BrianHicks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here's the repl session, thanks for adding that:
```
$ nix repl
Welcome to Nix version 2.1.2. Type :? for help.

nix-repl> :l <nixpkgs>
Added 9402 variables.

nix-repl> :b haskellPackages.aeson

this derivation produced the following outputs:
  doc -> /nix/store/qbkrxqqxzhw8wflddbcziwh3bwvyfw07-aeson-1.3.1.1-doc
  out -> /nix/store/4459ca3zhv80gbh5ql28r35lja9spn7b-aeson-1.3.1.1
```
