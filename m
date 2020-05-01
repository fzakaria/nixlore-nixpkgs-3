From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prosody: make module defaults comply with XEP-0423
Date: Fri, 01 May 2020 17:51:25 +0000
Message-ID: <86067.rc418656977@nixpkgs.nixlore.dev>
In-Reply-To: <86067.patch.f5b1e6bc215b@nixpkgs.nixlore.dev>
References: <86067@nixpkgs.nixlore.dev> <86067.patch.f5b1e6bc215b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86067#discussion_r418656977
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.xml b/nixos/modules/services/networking/prosody.xml
> @@ -0,0 +1,88 @@
> [...]
> +    and the <link xlink:href="https://xmpp.org/extensions/xep-0363.html">Http File Upload</link> ones.
> +    You'll need to create a DNS subdomain for each of those. The current convention being to name your
> +    MUC endpoint <literal>conference.your.domain</literal> and your HTTP upload domain <literal>upload.your.domain</literal>.
> +  </para>
> +  <para>
> +    A good configuration to start with, including a
> +    <link xlink:href="https://xmpp.org/extensions/xep-0045.html">Multi User Chat (MUC)</link>
> +    endpoint as well as a <link xlink:href="https://xmpp.org/extensions/xep-0363.html">Http File Upload</link>

```suggestion
    endpoint as well as a <link xlink:href="https://xmpp.org/extensions/xep-0363.html">HTTP File Upload</link>
```
