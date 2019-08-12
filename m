From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installer: Don't run as root
Date: Mon, 12 Aug 2019 18:33:16 +0000
Message-ID: <66338.rc313067576@nixpkgs.nixlore.dev>
In-Reply-To: <66338.rc313067091@nixpkgs.nixlore.dev>
References: <66338@nixpkgs.nixlore.dev> <66338.rc313067091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66338#discussion_r313067576
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
> @@ -65,9 +66,9 @@
> 
>     <para>
>      If you would like to continue the installation from a different machine you
> -    need to activate the SSH daemon via <literal>systemctl start
> -    sshd</literal>. In order to be able to login you also need to set a
> -    password for <literal>root</literal> using <literal>passwd</literal>.
> +    need to activate the SSH daemon via <command>systemctl start
> +    sshd</command>. You then must set a password for either <literal>root</literal> or

Well I'm thinking, someone tries to login as root and discovers "well I guess I have to set a password for root to if I want to use it?"
