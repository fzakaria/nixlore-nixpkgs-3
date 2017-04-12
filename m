From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Lib doc improvements
Date: Wed, 12 Apr 2017 22:12:53 +0000
Message-ID: <24835.rc111272669@nixpkgs.nixlore.dev>
In-Reply-To: <24835.rc111255116@nixpkgs.nixlore.dev>
References: <24835@nixpkgs.nixlore.dev> <24835.rc111255116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24835#discussion_r111272669
X-GitHub-Login: Profpatsch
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

Good catch, this looked like a GH formatting hickup to me, but I had to merge a syntax change in the function to get to master again and screwed up the positioning.
