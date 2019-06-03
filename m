From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pam: safe defaults for pam_ssh_agent_auth
Date: Mon, 03 Jun 2019 08:08:49 +0000
Message-ID: <62317.rc289728522@nixpkgs.nixlore.dev>
In-Reply-To: <62317.patch.fdecc4d6397d@nixpkgs.nixlore.dev>
References: <62317@nixpkgs.nixlore.dev> <62317.patch.fdecc4d6397d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62317#discussion_r289728522
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
> @@ -104,6 +104,19 @@
> [...]
>      </para>
>     </listitem>
> +   <listitem>
> +     <para>
> +       The <option>security.pam.enableSSHAgentAuth</option> module has been
> +       removed because it allowed a privilege escalation from any program running as the user.
> +       The options replacing it don't have the same default and may lock you out of your
> +       system, be extremly carefull when migrating!

`carefull` -> `careful`.
