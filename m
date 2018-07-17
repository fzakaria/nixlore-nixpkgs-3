From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xlog: init at 2.0.15
Date: Tue, 17 Jul 2018 11:24:25 +0000
Message-ID: <43606.rc202984595@nixpkgs.nixlore.dev>
In-Reply-To: <43606.patch.325dd796d181@nixpkgs.nixlore.dev>
References: <43606@nixpkgs.nixlore.dev> <43606.patch.325dd796d181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43606#discussion_r202984595
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xlog/default.nix b/pkgs/applications/misc/xlog/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +      '' Xlog is an amateur radio logging program.
> +         It supports cabrillo, ADIF, trlog (format also used by tlf),
> +         and EDI (ARRL VHF/UHF contest format) and can import twlog, editest and OH1AA logbook files.
> +         Xlog is able to do DXCC lookups and will display country information, CQ and ITU zone,
> +         location in latitude and longitude and distance and heading in kilometers or miles,
> +         both for short and long path. 
> +      '';
> +    homepage = "http://www.nongnu.org/xlog";

No quotes arround urls.
```homepage = http://www.nongnu.org/xlog;

```
