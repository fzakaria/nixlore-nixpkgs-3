From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerline-go: 1.15.0 -> 1.17.0
Date: Thu, 23 Apr 2020 15:55:14 +0000
Message-ID: <85864.rc413917957@nixpkgs.nixlore.dev>
In-Reply-To: <85864.patch.de6ebdff2f25@nixpkgs.nixlore.dev>
References: <85864@nixpkgs.nixlore.dev> <85864.patch.de6ebdff2f25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85864#discussion_r413917957
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/powerline-go/default.nix b/pkgs/tools/misc/powerline-go/default.nix
> @@ -2,13 +2,13 @@
> [...]
>      owner = "justjanne";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "06i07m68l24v29j01qp2y91rwsfqh4x1nc8sxkjzrc7q1c7fsc1r";
> +    sha256 = "0x6jfmrl7gp9zbvvkdyk23x3q7za50zmbnkjjbqf84n43cjgrcmd";
>    };
>  
>    modSha256 = "0mz1qrwar9cgrhrgw4z3gwhjj62bnfnn59ji31zkyvwlc1mqh9an";

```suggestion
  modSha256 = "02lrjhygr5hxnjb0ahl3vq06kywx35hh7p4xdzm780ymd655h9cl";
```
