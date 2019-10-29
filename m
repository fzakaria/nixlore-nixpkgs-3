From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pam: safe defaults for pam_ssh_agent_auth
Date: Tue, 29 Oct 2019 21:47:36 +0000
Message-ID: <62317.rc340342131@nixpkgs.nixlore.dev>
In-Reply-To: <62317.patch.fdecc4d6397d@nixpkgs.nixlore.dev>
References: <62317@nixpkgs.nixlore.dev> <62317.patch.fdecc4d6397d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62317#discussion_r340342131
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
> @@ -119,6 +119,19 @@
> [...]
>      </para>
>     </listitem>
> +   <listitem>
> +     <para>
> +       The <option>security.pam.enableSSHAgentAuth</option> module has been
> +       removed because it allowed a privilege escalation from any program running as the user.
> +       The options replacing it don't have the same default and may lock you out of your
> +       system, be extremly careful when migrating!

```suggestion
       system, be extremely careful when migrating!
```
(or just _very careful_)
