From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] otpgen: init at 97c7aa
Date: Sun, 17 May 2020 17:41:37 +0000
Message-ID: <87887.rc426286428@nixpkgs.nixlore.dev>
In-Reply-To: <87887.r413183280@nixpkgs.nixlore.dev>
References: <87887@nixpkgs.nixlore.dev> <87887.r413183280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87887#discussion_r426286428
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5738,6 +5738,8 @@ in
>  
>    otfcc = callPackage ../tools/misc/otfcc { };
>  
> +  otpgen = libsForQt5.callPackage ../tools/security/otpgen {};

And here we usually include space :wink: 

```suggestion
  otpgen = libsForQt5.callPackage ../tools/security/otpgen { };
```
