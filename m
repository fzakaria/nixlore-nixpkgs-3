From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Verify doc examples
Date: Wed, 17 Oct 2018 13:44:31 +0000
Message-ID: <48497.rc225934254@nixpkgs.nixlore.dev>
In-Reply-To: <48497.patch.26ac0b8120a1@nixpkgs.nixlore.dev>
References: <48497@nixpkgs.nixlore.dev> <48497.patch.26ac0b8120a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48497#discussion_r225934254
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/library/test.py b/doc/functions/library/test.py
> @@ -0,0 +1,116 @@
> [...]
> +else:
> +    filtered_examples = all_examples
> +
> +passed = 0
> +failed = []
> +
> +for example in filtered_examples:
> +    full_expression = """

Maybe want [f strings](https://www.python.org/dev/peps/pep-0498/)?
