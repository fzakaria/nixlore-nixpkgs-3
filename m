From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cocotb: init at 1.2.0
Date: Fri, 18 Oct 2019 16:01:08 +0000
Message-ID: <71288.rc336563495@nixpkgs.nixlore.dev>
In-Reply-To: <71288.patch.2c53f0f9f308@nixpkgs.nixlore.dev>
References: <71288@nixpkgs.nixlore.dev> <71288.patch.2c53f0f9f308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71288#discussion_r336563495
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4059,6 +4059,12 @@
> [...]
>      name = "Matthias Beyer";
>    };
> +  matthuszagh = {
> +    email = "huszaghmatt@gmail.com";
> +    github = "matthuszagh";
> +    githubId = 7377393;
> +    name = "Matt Huszagh";
> +  };

this should be a separate commit:
```
maintainers: add matthuszagh
pythonPackages.cocotb: init at ...
```
