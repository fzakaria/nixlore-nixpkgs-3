From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dwarf-fortress-packages.dwarf-fortress_0_47_02: init
Date: Sun, 09 Feb 2020 21:23:52 +0000
Message-ID: <79630.rc376816633@nixpkgs.nixlore.dev>
In-Reply-To: <79630.patch.9bf177eaa379@nixpkgs.nixlore.dev>
References: <79630@nixpkgs.nixlore.dev> <79630.patch.9bf177eaa379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79630#discussion_r376816633
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/unfuck.nix b/pkgs/games/dwarf-fortress/unfuck.nix
> @@ -33,6 +33,10 @@ let
>        sha256 = "1kszkb1d1vll8p04ja41nangsaxb5lv4p3xh2jhmsmipfixw7nvz";
>      };
>      "0.47.01" = {
> +      unfuckrelease = "0.47.01";

```suggestion
      unfuckRelease = "0.47.01";
```

to fix evaluation
