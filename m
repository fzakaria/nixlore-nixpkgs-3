From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add versions to packages missing it
Date: Thu, 24 May 2018 08:24:51 +0000
Message-ID: <41009.c391631713@nixpkgs.nixlore.dev>
In-Reply-To: <41009@nixpkgs.nixlore.dev>
References: <41009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41009#issuecomment-391631713
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41009&attempt_id=1de08e76-bcf8-45c3-a4b1-e67ae432e743)

Attempted: okteta, simgrid

The following builds were skipped because they don't evaluate on x86_64-linux: atlassian-cli, renoise

Partial log (click to expand)
```
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


/nix/store/x566ksywp0rwsffk9r379i68r7vry1ql-okteta-17.12.3
/nix/store/35kmyvj69pqgiw2lm2bngw4v8x6vmalb-simgrid-3.17
```
