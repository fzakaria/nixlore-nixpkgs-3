From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dafny: 1.9.8 -> 2.1.0
Date: Wed, 31 Jan 2018 15:31:12 +0000
Message-ID: <34453.r92965247@nixpkgs.nixlore.dev>
In-Reply-To: <34453@nixpkgs.nixlore.dev>
References: <34453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34453#pullrequestreview-92965247
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34453)

Partial log (click to expand)
```
MCS     [net_4_5] System.Design.dll
System.Data.Design/TypedDataSetSchemaImporterExtension.cs(50,50): warning CS0436: The type `System.Data.Design.TypedDataSetGenerator' conflicts with the imported type of same name'. Ignoring the imported type definition
System.Data.Design/TypedDataSetGenerator.cs(47,22): (Location of the symbol related to previous warning)
./../../class/lib/net_4_5/System.Web.dll (Location of the symbol related to previous warning)
building of '/nix/store/fmbw6islb5zz52cy6i863iw5hbfg6m39-mono-4.0.4.1.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/ffhd3m4cqpgiadffdhfvd8naww65wfqb-dotnetbuildhelpers.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3z8f5gdm2d4plz3m8js9zn4j4q5li8af-NUnit.Runners-2.6.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/8zmyc063miccwnd17bnsydl3vbxam6s1-Boogie-unstable-2017-01-03.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/mrksvfhq3srxazkz62psarmmdd8xj36g-Dafny-2.1.0.drv': 3 dependencies couldn't be built
error: build of '/nix/store/mrksvfhq3srxazkz62psarmmdd8xj36g-Dafny-2.1.0.drv' failed
```
