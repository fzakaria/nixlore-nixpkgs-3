From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: remove unused LDFLAGS in generic-builder
Date: Thu, 19 Jul 2018 19:52:21 +0000
Message-ID: <43825.c406394153@nixpkgs.nixlore.dev>
In-Reply-To: <43825@nixpkgs.nixlore.dev>
References: <43825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43825#issuecomment-406394153
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43825&attempt_id=8769162e-8d46-49c7-a18b-8200cab41c0c)

The following builds were skipped because they don't evaluate on x86_64-darwin: haskellPacakages.aeson

Partial log (click to expand)
```
Cannot nix-instantiate `haskellPacakages.aeson' because:
[31;1merror:[0m attribute 'haskellPacakages' in selection path 'haskellPacakages.aeson' not found

```
