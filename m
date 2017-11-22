From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] user-mgmt.xml: extraUsers => users
Date: Wed, 22 Nov 2017 21:14:20 +0000
Message-ID: <31941.rc152680076@nixpkgs.nixlore.dev>
In-Reply-To: <31941.patch.99864c4a795e@nixpkgs.nixlore.dev>
References: <31941@nixpkgs.nixlore.dev> <31941.patch.99864c4a795e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31941#discussion_r152680076
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/user-mgmt.xml b/nixos/doc/manual/configuration/user-mgmt.xml
> @@ -54,7 +54,7 @@ to the user specification.</para>
>  group named <literal>students</literal> shall exist:
> 
>  <programlisting>
> -users.extraGroups.students.gid = 1000;
> +users.groups.students.gid = 1000;

this is ok.
