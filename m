From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add pdfrw and pagelabels
Date: Fri, 11 Oct 2019 17:40:43 +0000
Message-ID: <69637.rc334101666@nixpkgs.nixlore.dev>
In-Reply-To: <69637.patch.017c42daedde@nixpkgs.nixlore.dev>
References: <69637@nixpkgs.nixlore.dev> <69637.patch.017c42daedde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69637#discussion_r334101666
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/termpdf.py/default.nix b/pkgs/applications/misc/termpdf.py/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    bibtool pybtex pymupdf pyperclip roman pagelabels pdfrw
> +    pynvim setuptools
> +  ];
> +
> +  doCheck = false;

```suggestion
  # upstream doesn't contain tests
  doCheck = false;
```
