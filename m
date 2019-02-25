From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: Enable TLS 1.3 support
Date: Mon, 25 Feb 2019 00:07:40 +0000
Message-ID: <56233.rc259649723@nixpkgs.nixlore.dev>
In-Reply-To: <56233.rc259582692@nixpkgs.nixlore.dev>
References: <56233@nixpkgs.nixlore.dev> <56233.rc259582692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56233#discussion_r259649723
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1903.xml b/nixos/doc/manual/release-notes/rl-1903.xml
> @@ -645,6 +645,9 @@
>         This may break some older applications that still rely on those symbols.
>         An upgrade guide can be found <link xlink:href="https://www.open-mpi.org/faq/?category=mpi-removed">here</link>.
>       </para>
> +    <para>
> +     The nginx now relies on OpenSSL 1.1 and supports TLS 1.3 by default. You can change the supported protocols using <xref linkend="opt-services.nginx.sslProtocols"/>

I was more referring to the lack of the word "package" to qualify "nginx" to help it read easier, and placing emphasis on the "requirement" part. Yes, the full text should be:

> The nginx package now requires OpenSSL 1.1, and supports TLS 1.3 by default.
