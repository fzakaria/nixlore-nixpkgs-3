From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: refactor
Date: Mon, 24 Feb 2020 05:10:13 +0000
Message-ID: <60664.c590169487@nixpkgs.nixlore.dev>
In-Reply-To: <60664@nixpkgs.nixlore.dev>
References: <60664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60664#issuecomment-590169487
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://github.com/NationalSecurityAgency/ghidra/issues/1 the way to configure Ghidra for high-res displays is to edit 
```
/nix/store/fn9y7vc900hwq9qhmjj0zb7kxx5swydd-ghidra-9.1/lib/ghidra/support/launch.properties
```
Now, on nix I surely shouldn’t edit that fiile… does this PR add support for overriding these properties, or should I open a separate issue for that?
