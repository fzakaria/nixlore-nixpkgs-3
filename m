From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nixpkgs manual: expand documentation for overlays
Date: Fri, 11 Aug 2017 12:37:47 +0000
Message-ID: <28082.rc132675557@nixpkgs.nixlore.dev>
In-Reply-To: <28082.patch.22517083f796@nixpkgs.nixlore.dev>
References: <28082@nixpkgs.nixlore.dev> <28082.patch.22517083f796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28082#discussion_r132675557
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/overlays.xml b/doc/overlays.xml
> @@ -8,59 +8,62 @@
> [...]
> 
>  <section xml:id="sec-overlays-install">
> -<title>Installing Overlays</title>
> +<title>Installing overlays</title>
> 
> -<para>The set of overlays is looked for in the following places. The
> -first one present is considered, and all the rest are ignored:
> +<para>The list of overlays is determined as follows:

Maybe I missed it, but seems like the new version does not mention that only the first match is used (or is that not actually the case?)
