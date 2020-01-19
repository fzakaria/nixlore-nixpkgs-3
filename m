From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dotnet-sdk: Allow multiple packages
Date: Sun, 19 Jan 2020 02:31:53 +0000
Message-ID: <73262.c575959465@nixpkgs.nixlore.dev>
In-Reply-To: <73262@nixpkgs.nixlore.dev>
References: <73262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73262#issuecomment-575959465
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Jumblemuddle I am using `nix repl` to intsall it in my profile:
```
$ nix repl /path/to/nixpkgs
nix-repl> :i with dotnetCorePackages; combinePackages [ sdk_3_1 sdk_2_2 sdk_3_0 aspnetcore_2_1 ]
```
Don't know if it is possible with `nix-env`
