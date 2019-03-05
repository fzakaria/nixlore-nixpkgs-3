From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding railcar container module
Date: Tue, 05 Mar 2019 10:30:36 +0000
Message-ID: <56411.rc262436595@nixpkgs.nixlore.dev>
In-Reply-To: <56411.patch.841387671e50@nixpkgs.nixlore.dev>
References: <56411@nixpkgs.nixlore.dev> <56411.patch.841387671e50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56411#discussion_r262436595
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/ocitools.xml b/doc/functions/ocitools.xml
> @@ -0,0 +1,101 @@
> [...]
> +      All referenced packages inside the derivation will be made available
> +      inside the container
> +     </para>
> +    </callout>
> +    <callout arearefs='ex-ociTools-buildContainer-2'>
> +     <para>
> +      <varname>mounts</varname> specifies additional mount points chosen by the
> +      user. By default only required mountpoints are made available inside the

```
      user. By default only a minimal set of necessary filesystems are mounted into the container (e.g procfs, cgroupfs)
```
