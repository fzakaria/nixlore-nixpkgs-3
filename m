From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add dunst service
Date: Fri, 09 Aug 2019 14:12:25 +0000
Message-ID: <58209.rc312497720@nixpkgs.nixlore.dev>
In-Reply-To: <58209.patch.96440760a5ec@nixpkgs.nixlore.dev>
References: <58209@nixpkgs.nixlore.dev> <58209.patch.96440760a5ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58209#discussion_r312497720
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/dunst.nix b/nixos/modules/services/x11/dunst.nix
> @@ -0,0 +1,141 @@
> [...]
> +
> +       There are 2 parts in configuring a rule: Defining when a rule
> +       matches and should apply (called filtering in the man page)
> +       and then the actions that should be taken when the rule is
> +       matched (called modifying in the man page).
> +    '';
> +    example = {
> +      signed_off = {

To make newlines show up nicely in the manual, you need
```nix
{
  example = literalExample ''
    ...
  '';
}
```
