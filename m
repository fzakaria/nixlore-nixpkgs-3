From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [RFC] nixpkgs/tests: create nixos-independent PoC tests
Date: Tue, 13 Mar 2018 19:36:19 +0000
Message-ID: <36842.rc174258472@nixpkgs.nixlore.dev>
In-Reply-To: <36842.rc174238450@nixpkgs.nixlore.dev>
References: <36842@nixpkgs.nixlore.dev> <36842.rc174238450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36842#discussion_r174258472
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/tests/data/latex-file.tex b/tests/data/latex-file.tex
> @@ -0,0 +1,10 @@
> [...]
> +\begin{document}
> +
> +\LARGE
> +
> +Test LaTeX content
> +
> +\end{document}
> +

Actually, maybe having this test as a combined test was a mistake anyway.
