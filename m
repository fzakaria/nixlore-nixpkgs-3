From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ksuperkey: git-2015-07-21 -> 0.4
Date: Sun, 17 May 2020 00:54:52 +0000
Message-ID: <87995.rc426204739@nixpkgs.nixlore.dev>
In-Reply-To: <87995.patch.a57176cab471@nixpkgs.nixlore.dev>
References: <87995@nixpkgs.nixlore.dev> <87995.patch.a57176cab471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87995#discussion_r426204739
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/ksuperkey/default.nix b/pkgs/tools/X11/ksuperkey/default.nix
> @@ -1,27 +1,28 @@
> [...]
> -  src = fetchgit {
> -    url = "https://github.com/hanschen/ksuperkey";
> -    rev = "e75a31a0e3e80b14341e92799a7ce3232ac37639";
> -    sha256 = "0y4wkak9dvcm14g54ll1ln9aks2az63hx8fv7b8d3nscxjbkxl6g";
> +  src = fetchFromGitHub {
> +    owner = "hanschen";
> +    repo = "ksuperkey";
> +    rev = "v0.4";

```suggestion
    rev = "v${version}";
```
