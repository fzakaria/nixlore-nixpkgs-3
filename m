From: "xvapx" <xvapx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove/crashplan
Date: Sat, 31 Aug 2019 16:16:28 +0000
Message-ID: <67818.rc319729079@nixpkgs.nixlore.dev>
In-Reply-To: <67818.rc319719085@nixpkgs.nixlore.dev>
References: <67818@nixpkgs.nixlore.dev> <67818.rc319719085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67818#discussion_r319729079
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
> @@ -591,6 +591,20 @@
> [...]
> +   <listitem>
> +    <para>
> +      The <literal>crashplan</literal> package and the
> +      <literal>crashplan</literal> service have been removed from nixpkgs due to
> +      crashplan shutting down the service.
> +    </para>
> +   </listitem>
> +   <listitem>

They are actually two packages and two services: 
* The `crashplan` package and `crashplan` service for home users, discontinued by crashplan.  
* The `crashplansb` package and `crashplan-small-business` service, currently offered by crashplan but unmaintained and broken in nixpkgs.    

I can merge both notes in a single one if that is preferred.
