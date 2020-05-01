From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prosody: make module defaults comply with XEP-0423
Date: Fri, 01 May 2020 17:49:57 +0000
Message-ID: <86067.rc418656320@nixpkgs.nixlore.dev>
In-Reply-To: <86067.patch.f5b1e6bc215b@nixpkgs.nixlore.dev>
References: <86067@nixpkgs.nixlore.dev> <86067.patch.f5b1e6bc215b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86067#discussion_r418656320
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.xml b/nixos/modules/services/networking/prosody.xml
> @@ -0,0 +1,88 @@
> [...]
> +  <para>
> +    The XMPP community tackles this problem by creating a meta-XEP
> +    listing a decent set of XEPs you should implement. This meta-XEP
> +    is issued every year, the 2020 edition being
> +    <link xlink:href="https://xmpp.org/extensions/xep-0423.html">XEP-0423</link>.
> +  </para>
> +  <para>
> +    The NixOS Prosody module will implement most of these recommandend XEPs out of

```suggestion
    The NixOS Prosody module will implement most of these recommended XEPs out of
```
