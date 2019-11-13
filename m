From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk_3: init at 3.0.100
Date: Wed, 13 Nov 2019 17:44:15 +0000
Message-ID: <69392.c553520803@nixpkgs.nixlore.dev>
In-Reply-To: <69392@nixpkgs.nixlore.dev>
References: <69392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69392#issuecomment-553520803
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @jonringer, would you by any chance want to become a maintainer for dotnet in nixpkgs? More specifically these ones:

```
pkgs/development/compilers/coreclr/default.nix:    maintainers = with maintainers; [ kuznero ];
pkgs/development/compilers/dotnet/sdk/default.nix:      maintainers = with maintainers; [ kuznero ];
```

I had long moved to a completely different tech stack which is not making me a good maintainer for these packages. Please consider taking it over.
