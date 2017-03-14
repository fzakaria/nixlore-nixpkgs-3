From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add docFn to lib, to automatically generate documentation for lib functions
Date: Tue, 14 Mar 2017 11:49:37 +0000
Message-ID: <23505.rc105886357@nixpkgs.nixlore.dev>
In-Reply-To: <23505.rc105878687@nixpkgs.nixlore.dev>
References: <23505@nixpkgs.nixlore.dev> <23505.rc105878687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23505#discussion_r105886357
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/manual.xml b/doc/manual.xml
> @@ -16,6 +16,7 @@
>    <xi:include href="cross-compilation.xml" />
>    <xi:include href="configuration.xml" />
>    <xi:include href="functions.xml" />
> +  <xi:include href="lib.xml" />

@zimbatm yes, see my top comment. The last refactor did not modify the content at all.
