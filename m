From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CODEOWNERS: add Profpatsch to various paths
Date: Thu, 07 Sep 2017 12:14:44 +0000
Message-ID: <29061.rc137522039@nixpkgs.nixlore.dev>
In-Reply-To: <29061.rc137498411@nixpkgs.nixlore.dev>
References: <29061@nixpkgs.nixlore.dev> <29061.rc137498411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29061#discussion_r137522039
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
> @@ -7,15 +7,26 @@
>  # For documentation on this file, see https://help.github.com/articles/about-codeowners/
>  # Mentioned users will get code review requests.
>  
> +# Boostraping and core infra
> +pkgs/stdenv/	@Ericson2314
> +pkgs/build-support/cc-wrapper/	@Ericson2314

I think it would be a decent idea to use "code owners" to replace the mention bot (and I feel that had been mentioned somewhere). Rather than a strict definition of "owning" the code, it would be more in the sense of "I'd like to be invited to review PRs of this code"
