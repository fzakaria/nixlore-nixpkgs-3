From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixTeX
Date: Tue, 08 Sep 2015 16:30:43 +0000
Message-ID: <287.c138622532@nixpkgs.nixlore.dev>
In-Reply-To: <287@nixpkgs.nixlore.dev>
References: <287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287#issuecomment-138622532
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like all `xelatex` problems are gone now; I was able to compile this:

```
\documentclass{article}

\usepackage{fontspec}
\setmainfont{Source Code Pro}

\begin{document}
Lorem ipsum...
\end{document}
```

having `Source Code Pro` installed in NixOS. Thank you very much for help!
