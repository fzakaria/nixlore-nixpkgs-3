From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kubernetes: 1.9.7 -> 1.10.3
Date: Sat, 26 May 2018 14:15:17 +0000
Message-ID: <41073.rc191049891@nixpkgs.nixlore.dev>
In-Reply-To: <41073.rc191046527@nixpkgs.nixlore.dev>
References: <41073@nixpkgs.nixlore.dev> <41073.rc191046527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41073#discussion_r191049891
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1809.xml b/nixos/doc/manual/release-notes/rl-1809.xml
> @@ -241,6 +241,18 @@ $ nix-instantiate -E '(import &lt;nixpkgsunstable&gt; {}).gitFull'
> [...]
> +    <para>
> +     The option <varname>services.kubernetes.apiserver.admissionControl</varname>
> +     was renamed to <varname>services.kubernetes.apiserver.enableAdmissionPlugins</varname>.
> +    </para>
> +   </listitem>
> +   <listitem>
> +    <para>
> +     Recommented way to access the Kubernetes Dashboard is with HTTPS (TLS)

Will fix the typo in an upcoming PR. Thanks :-)
