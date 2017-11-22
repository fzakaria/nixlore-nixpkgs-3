From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] user-mgmt.xml: extraUsers => users
Date: Wed, 22 Nov 2017 21:14:14 +0000
Message-ID: <31941.rc152680063@nixpkgs.nixlore.dev>
In-Reply-To: <31941.patch.99864c4a795e@nixpkgs.nixlore.dev>
References: <31941@nixpkgs.nixlore.dev> <31941.patch.99864c4a795e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31941#discussion_r152680063
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/user-mgmt.xml b/nixos/doc/manual/configuration/user-mgmt.xml
> @@ -12,11 +12,11 @@ management.  In the declarative style, users are specified in
> [...]
>  <programlisting>
> -users.extraUsers.alice =
> +users.users.alice =
>    { isNormalUser = true;
>      home = "/home/alice";
>      description = "Alice Foobar";
> -    extraGroups = [ "wheel" "networkmanager" ];
> +    groups = [ "wheel" "networkmanager" ];

this one is actually not valid.
