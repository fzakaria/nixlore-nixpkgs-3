From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pax: init at 0.4.0
Date: Tue, 08 Jan 2019 17:16:07 +0000
Message-ID: <53660.rc246080162@nixpkgs.nixlore.dev>
In-Reply-To: <53660.patch.a0ce8e2accb6@nixpkgs.nixlore.dev>
References: <53660@nixpkgs.nixlore.dev> <53660.patch.a0ce8e2accb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53660#discussion_r246080162
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2312,7 +2312,11 @@
>      email = "tierpluspluslists@gmail.com";
>      name = "Karn Kallio";
>    };
> -
> +  klntsky = {

You can use your github name here.
```nix
{
  "8084" = {
    # ...
  };
}
```

```nix
{
  maintainers = [ maintainers."8084" ];
}
```
