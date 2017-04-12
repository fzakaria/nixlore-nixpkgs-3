From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Lib doc improvements
Date: Wed, 12 Apr 2017 20:41:59 +0000
Message-ID: <24835.rc111255116@nixpkgs.nixlore.dev>
In-Reply-To: <24835.patch.ce4ff6b4f453@nixpkgs.nixlore.dev>
References: <24835@nixpkgs.nixlore.dev> <24835.patch.ce4ff6b4f453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24835#discussion_r111255116
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests.nix b/lib/tests.nix
> @@ -278,3 +248,45 @@ runTests {
>    };
>  
>  }
> +
> +
> +# MISC
> +
> +  testOverridableDelayableArgsTest = {

Looks like this was moved out of attrset passed to `runTests`?
