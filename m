From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add day night plasma wallpapers
Date: Fri, 22 May 2020 16:19:47 +0000
Message-ID: <88542.c632778271@nixpkgs.nixlore.dev>
In-Reply-To: <88542@nixpkgs.nixlore.dev>
References: <88542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88542#issuecomment-632778271
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR, Scott.

You can use this module in your configuration.nix with:

```
{
  imports = [
    ./path/to/day-night-plasma-wallpapers.nix
  ];
}
```

You'll need to define the package slightly differently, though. In general, I think given the age of the module's software it would be a better fit for NUR: https://github.com/nix-community/nur
