From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Nixpkgs documentation additions for 19.03
Date: Sun, 27 Jan 2019 07:32:30 +0000
Message-ID: <54659.rc251224012@nixpkgs.nixlore.dev>
In-Reply-To: <54659.patch.d7b62cb601b4@nixpkgs.nixlore.dev>
References: <54659@nixpkgs.nixlore.dev> <54659.patch.d7b62cb601b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54659#discussion_r251224012
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/fetchers.xml b/doc/functions/fetchers.xml
> @@ -0,0 +1,198 @@
> [...]
> +        <literal>owner</literal> is a string corresponding to the
> +        GitHub user or organization that controls this repository.
> +        <literal>repo</literal> corresponds to the name of the
> +        software repository. These are located at the top of every
> +        GitHub HTML page as
> +        <literal>owner</literal>/<literal>repo</literal>.
> +        <literal>rev</literal> corresponds to the Git commit hash or
> +        tag that will be downloaded from Git. Finally,

```suggestion
        tag (e.g <literal>v1.0</literal>) that will be downloaded from Git. Finally,
```
