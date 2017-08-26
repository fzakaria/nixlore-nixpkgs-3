From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: explain pull request template
Date: Sat, 26 Aug 2017 18:04:36 +0000
Message-ID: <28589.rc135393969@nixpkgs.nixlore.dev>
In-Reply-To: <28589.patch.aae774571e6f@nixpkgs.nixlore.dev>
References: <28589@nixpkgs.nixlore.dev> <28589.patch.aae774571e6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28589#discussion_r135393969
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/submitting-changes.xml b/doc/submitting-changes.xml
> @@ -224,6 +224,139 @@ Additional information.
> [...]
> +    <title>Tested via one or more NixOS test(s) if existing and applicable for the change (look inside nixos/tests)</title>
> +    <para>
> +      Packages with automated tests are much more likely to be merged in a
> +      timely fashion because it doesn't require as much manual testing by the
> +      maintainer to verify the functionality of the package. If there are
> +      existing tests for the package, they should be ran to verify your changes
> +      do not break the tests. Tests only apply to packages with NixOS modules
> +      defined and can only be ran on NixOS. For more details on writing and

```diff
- can be only ran on NixOS
+ can be only ran on Linux
```
our tests are using qemu so they are not limited to NixOS.
