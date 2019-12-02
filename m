From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: support overridable virtual hosts
Date: Mon, 02 Dec 2019 22:50:41 +0000
Message-ID: <73113.rc352901832@nixpkgs.nixlore.dev>
In-Reply-To: <73113.patch.79215f0df1dd@nixpkgs.nixlore.dev>
References: <73113@nixpkgs.nixlore.dev> <73113.patch.79215f0df1dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73113#discussion_r352901832
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
> @@ -199,6 +199,27 @@
> [...]
> +    </para>
> +    <para>
> +      The <link linkend="opt-services.httpd.virtualHosts">services.httpd.virtualHosts.&lt;name&gt;</link>
> +      option has changed type from a list of submodules to an attribute set of submodules, better matching
> +      <link linkend="opt-services.ngninx.virtualHosts">services.nginx.virtualHosts.&lt;name&gt;</link>.
> +    </para>
> +    <para>
> +      This change comes with the addition of the following options which mimic thefunctionality of their <literal>nginx</literal> counterparts:

```suggestion
      This change comes with the addition of the following options which mimic the functionality of their <literal>nginx</literal> counterparts:
```
