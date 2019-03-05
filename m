From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding railcar container module
Date: Tue, 05 Mar 2019 10:38:48 +0000
Message-ID: <56411.rc262439742@nixpkgs.nixlore.dev>
In-Reply-To: <56411.patch.841387671e50@nixpkgs.nixlore.dev>
References: <56411@nixpkgs.nixlore.dev> <56411.patch.841387671e50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56411#discussion_r262439742
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/ocitools.xml b/doc/functions/ocitools.xml
> @@ -0,0 +1,101 @@
> [...]
> +      string for a container. By default it's <literal>x86_64</literal> and can
> +      be omitted.
> +     </para>
> +    </callout>
> +    <callout arearefs='ex-ociTools-buildContainer-6'>
> +     <para>
> +      <varname>readonly</varname> can be used to make a container read-only. By
> +      default it's <literal>false</literal> and can be omitted.

```
<varname>readonly</varname> makes the container's rootfs read-only if it is set to true.
The default value is false <literal>false</literal>.
```
