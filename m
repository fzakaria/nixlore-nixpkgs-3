From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-appraise: init unstable at 2018-02-26
Date: Tue, 18 Sep 2018 07:41:18 +0000
Message-ID: <46781.rc218327174@nixpkgs.nixlore.dev>
In-Reply-To: <46781.patch.69f028ea017f@nixpkgs.nixlore.dev>
References: <46781@nixpkgs.nixlore.dev> <46781.patch.69f028ea017f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46781#discussion_r218327174
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-appraise/default.nix b/pkgs/applications/version-management/git-and-tools/git-appraise/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    inherit rev;
> +    url = "https://github.com/google/git-appraise";
> +    sha256 = "04xkp1jpas1dfms6i9j09bgkydih0q10nhwn75w9ds8hi2qaa3sa";
> +  };
> +
> +  meta = {
> +    description = "Distributed code review system for Git repos";
> +    homepage = "https://github.com/google/git-appraise";

Prefer unquoted urls when you're not doing subtitutions within them
