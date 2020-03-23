From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gwyddion: 2.48 -> 2.55 (and add options)
Date: Mon, 23 Mar 2020 17:19:38 +0000
Message-ID: <83114.rc396620970@nixpkgs.nixlore.dev>
In-Reply-To: <83114.patch.73c96646f640@nixpkgs.nixlore.dev>
References: <83114@nixpkgs.nixlore.dev> <83114.patch.73c96646f640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83114#discussion_r396620970
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1257,6 +1257,20 @@
> [...]
> +      { longkeyid = "rsa4096/0xB67DB1D20A93A9F9";
> +        fingerprint = "32B1 6EE7 DBA5 16DE 526E  4C5A B67D B1D2 0A93 A9F9";
> +      }
> +      { longkeyid = "rsa4096/0x1A1D58B86AE2AABD";
> +        fingerprint = "669C 1D24 5A87 DB34 6BE4  3216 1A1D 58B8 6AE2 AABD";
> +      }
> +    ];
> +  };

should be a separate commit:

```
maintainers: add cge
```
