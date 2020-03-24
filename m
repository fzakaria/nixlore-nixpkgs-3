From: "ianmjones" <ianmjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedrive: 2.3.13 -> 2.4.0
Date: Tue, 24 Mar 2020 19:31:50 +0000
Message-ID: <83280.rc397409539@nixpkgs.nixlore.dev>
In-Reply-To: <83280.patch.14efd6e99978@nixpkgs.nixlore.dev>
References: <83280@nixpkgs.nixlore.dev> <83280.patch.14efd6e99978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83280#discussion_r397409539
X-GitHub-Login: ianmjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -108,6 +108,11 @@
>        <link linkend="opt-security.duosec.integrationKey">security.duosec.integrationKey</link>.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +      The package <package>onedrive</package> needs the end user to reauthorize the client for all the accounts. Details <link xlink:href="https://github.com/abraunegg/onedrive/issues/835">here</link>.

"here" isn't great context for links.

Can we use something like the following instead?
```
Details can be found in onedrive's <link xlink:href="https://github.com/abraunegg/onedrive/issues/835">GitHub issue #835</link>.
```
