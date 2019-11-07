From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: 3.0.2 -> 3.1.0
Date: Thu, 07 Nov 2019 03:41:23 +0000
Message-ID: <72952.rc343464954@nixpkgs.nixlore.dev>
In-Reply-To: <72952.patch.0eab53f4687d@nixpkgs.nixlore.dev>
References: <72952@nixpkgs.nixlore.dev> <72952.patch.0eab53f4687d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72952#discussion_r343464954
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lego/default.nix b/pkgs/tools/admin/lego/default.nix
> @@ -2,16 +2,16 @@
> [...]
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "0q73522yblcjsyscsppwnxfw6m249zr9whb93bhv5i5z012gy6mx";
> +    sha256 = "00m2w987czqj3l94834fpzc019pqi60jrqk4cnlfnc5mxjb0dbq1";
>    };
>  
> -  modSha256 = "00pl8l8h01rfxyd0l4487x55kfqhpm0ls84kxmgz3vph7irm6hcq";
> +  modSha256 = "0jhhzwz0z8wg9a6y0r32vsigzxblzwqykjgkmwrik06kph0dz7dc";

```suggestion
  modSha256 = "0k3p11cji3p4nzr8aia8hp01wyx1qfx84259dwbfwg1b32ln8rkc";
```
