From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Checked maintainers
Date: Thu, 02 Apr 2020 21:18:41 +0000
Message-ID: <82461.rc402601964@nixpkgs.nixlore.dev>
In-Reply-To: <82461.patch.f9eb3d158a47@nixpkgs.nixlore.dev>
References: <82461@nixpkgs.nixlore.dev> <82461.patch.f9eb3d158a47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82461#discussion_r402601964
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -315,6 +315,21 @@ rec {
> [...]
> +
> +     Type: string -> string
> +
> +     Example:
> +       escapeNixIdentifier "hello"
> +       => "hello"
> +       escapeNixIdentifier "0abc"
> +       => "\"3abc\""

Minor:
```suggestion
       => "\"0abc\""
```
