From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installer: Don't run as root
Date: Mon, 12 Aug 2019 18:31:00 +0000
Message-ID: <66338.rc313066520@nixpkgs.nixlore.dev>
In-Reply-To: <66338.patch.397c7d26fcb0@nixpkgs.nixlore.dev>
References: <66338@nixpkgs.nixlore.dev> <66338.patch.397c7d26fcb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66338#discussion_r313066520
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
> @@ -29,13 +29,14 @@
>    </para>
> 
>    <para>
> -   You are logged-in automatically as <literal>root</literal>. (The
> -   <literal>root</literal> user account has an empty password.)
> +   You are logged-in automatically as <literal>nixos</literal>.

```suggestion
   You are logged-in automatically as the <literal>nixos</literal> user.
```
