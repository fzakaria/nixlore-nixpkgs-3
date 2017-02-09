From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: Allow nixpkgs to take localSystem directly
Date: Thu, 09 Feb 2017 01:37:24 +0000
Message-ID: <22575.rc100214517@nixpkgs.nixlore.dev>
In-Reply-To: <22575.patch.8cd4c31d6b8c@nixpkgs.nixlore.dev>
References: <22575@nixpkgs.nixlore.dev> <22575.patch.8cd4c31d6b8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22575#discussion_r100214517
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/cross-compilation.xml b/doc/cross-compilation.xml
> @@ -132,9 +132,23 @@
> 
>  <section xml:id="sec-cross-usage">
>    <title>Cross-building packages</title>
> +  <note><para>
> +    More information needs to moved from the old wiki for this section.

Maybe link to the relevant pages for now?
