From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GitHub Actions: check editorconfig in PRs
Date: Sat, 16 May 2020 06:50:09 +0000
Message-ID: <87853.rc426125899@nixpkgs.nixlore.dev>
In-Reply-To: <87853.patch.a42190fc0785@nixpkgs.nixlore.dev>
References: <87853@nixpkgs.nixlore.dev> <87853.patch.a42190fc0785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87853#discussion_r426125899
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/editorconfig.yml b/.github/workflows/editorconfig.yml
> @@ -0,0 +1,20 @@
> [...]
> +
> +jobs:
> +  editorconfig:
> +    runs-on: ubuntu-latest
> +    steps:
> +    - name: checkout
> +      uses: actions/checkout@master
> +    - name: disable nix file indent size

```suggestion
    - name: disable nix file indent size check
```
