From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_gnupg: init at 0.1
Date: Tue, 25 Aug 2020 23:03:45 +0000
Message-ID: <78143.rc476829590@nixpkgs.nixlore.dev>
In-Reply-To: <78143.patch.d9d3013117db@nixpkgs.nixlore.dev>
References: <78143@nixpkgs.nixlore.dev> <78143.patch.d9d3013117db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78143#discussion_r476829590
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -56,6 +56,12 @@
>        fingerprint = "F466 A548 AD3F C1F1 8C88  4576 8702 7528 B006 D66D";
>      }];
>    };
> +  "0x6d6178" = {

https://github.com/NixOS/nixpkgs/blob/e6ec21dfa3feaafccf90a5234d4f0b5c3a48cddb/maintainers/maintainer-list.nix#L29-L34

We now have a rule about handles that begin with a numeral.
```suggestion
  _0x6d6178 = {
```

 Please also rebase the PR on master.
