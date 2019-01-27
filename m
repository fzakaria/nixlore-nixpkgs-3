From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Nixpkgs documentation additions for 19.03
Date: Sun, 27 Jan 2019 07:30:13 +0000
Message-ID: <54659.rc251223968@nixpkgs.nixlore.dev>
In-Reply-To: <54659.patch.d7b62cb601b4@nixpkgs.nixlore.dev>
References: <54659@nixpkgs.nixlore.dev> <54659.patch.d7b62cb601b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54659#discussion_r251223968
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/fetchers.xml b/doc/functions/fetchers.xml
> @@ -0,0 +1,198 @@
> [...]
> +   <varlistentry>
> +     <term>
> +      <literal>fetchgit</literal>
> +     </term>
> +     <listitem>
> +      <para>
> +       Used with Git. Expects <literal>url</literal> to a Git repo,
> +       <literal>rev</literal>, and <literal>sha256</literal>.

```suggestion
       <literal>rev</literal>, and <literal>sha256</literal>.
       <literal>rev</literal> in this case can be full the git commit id (SHA1 hash)
       or a tag name like <literal>refs/tags/v1.0</literal>.
```
