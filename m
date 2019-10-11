From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add pdfrw and pagelabels
Date: Fri, 11 Oct 2019 17:40:48 +0000
Message-ID: <69637.rc334101708@nixpkgs.nixlore.dev>
In-Reply-To: <69637.patch.017c42daedde@nixpkgs.nixlore.dev>
References: <69637@nixpkgs.nixlore.dev> <69637.patch.017c42daedde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69637#discussion_r334101708
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/termpdf.py/default.nix b/pkgs/applications/misc/termpdf.py/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +, pymupdf
> +, pynvim
> +, pyperclip
> +, roman
> +, pdfrw
> +, pagelabels
> +, setuptools
> +}:

```suggestion
}:

```
