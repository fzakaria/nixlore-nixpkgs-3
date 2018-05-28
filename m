From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/scripts/update-python-libraries: support fetchFromGitHub
Date: Mon, 28 May 2018 06:52:37 +0000
Message-ID: <41149.rc191124552@nixpkgs.nixlore.dev>
In-Reply-To: <41149.patch.c663436531f2@nixpkgs.nixlore.dev>
References: <41149@nixpkgs.nixlore.dev> <41149.patch.c663436531f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41149#discussion_r191124552
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update-python-libraries b/maintainers/scripts/update-python-libraries
> @@ -60,10 +64,19 @@ def _get_values(attribute, text):
>  
>      :returns: List of matches.
>      """
> +    # Find occurences of 'attribute = "string";'

Why are the following changes needed? Could you update the docstring to describe what this function does.
