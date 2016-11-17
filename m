From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Java packages
Date: Thu, 17 Nov 2016 01:08:24 +0000
Message-ID: <20444.rc88367814@nixpkgs.nixlore.dev>
In-Reply-To: <20444.rc88186920@nixpkgs.nixlore.dev>
References: <20444@nixpkgs.nixlore.dev> <20444.rc88186920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20444#discussion_r88367814
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/java-modules/maven-minimal.nix b/pkgs/development/java-modules/maven-minimal.nix
> @@ -0,0 +1,147 @@
> [...]
> +      classworlds_1_1
> +      commonsCli_1_0
> +      commonsLang_2_1
> +      commonsLang3_3_1
> +      commonsLoggingApi_1_1
> +      findbugsJsr305_2_0_1
> +      googleCollections_1_0
> +      junit_3_8_1

Agreed, you could strip certain dependencies if you choose to skip tests. However, that did not seem worth the effort right now. Most builds from source should want to not skip tests :)
