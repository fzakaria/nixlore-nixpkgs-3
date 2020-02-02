From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sendgrid-python: init at 6.1.1
Date: Sun, 02 Feb 2020 23:19:21 +0000
Message-ID: <78649.rc373884147@nixpkgs.nixlore.dev>
In-Reply-To: <78649.patch.4d359455d0f4@nixpkgs.nixlore.dev>
References: <78649@nixpkgs.nixlore.dev> <78649.patch.4d359455d0f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78649#discussion_r373884147
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6225,6 +6227,8 @@ in {
>  
>    send2trash = callPackage ../development/python-modules/send2trash { };
>  
> +  sendgrid = callPackage ../development/python-modules/sendgrid {};

```suggestion
  sendgrid = callPackage ../development/python-modules/sendgrid { };
```

ditto
