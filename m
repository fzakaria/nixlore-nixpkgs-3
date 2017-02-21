From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iputils: 20151218 -> 20161105
Date: Tue, 21 Feb 2017 23:27:14 +0000
Message-ID: <22822.rc102346529@nixpkgs.nixlore.dev>
In-Reply-To: <22822.patch.45719174c3a8@nixpkgs.nixlore.dev>
References: <22822@nixpkgs.nixlore.dev> <22822.patch.45719174c3a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22822#discussion_r102346529
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1703.xml b/nixos/doc/manual/release-notes/rl-1703.xml
> @@ -217,6 +217,18 @@ following incompatible changes:</para>
>      </para>
>    </listitem>
> 
> +  <listitem>
> +    <para>
> +    Iputils are no longer provide ping6 and traceroute6. The functionality of
> +    these tools were integrated respectively into ping and traceroute. To

were -> have been, respectively into ping and traceroute -> into ping and traceroute respectively
