From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixTeX
Date: Tue, 08 Sep 2015 16:04:49 +0000
Message-ID: <287.c138612742@nixpkgs.nixlore.dev>
In-Reply-To: <287@nixpkgs.nixlore.dev>
References: <287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287#issuecomment-138612742
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minimal set: `scheme-basic xetex dehyph-exptl`. See the test command above (I don't really know what it does but from other logs it should finish correctly for `xelatex` to work). Alternatively you can try to compile this:

```
\documentclass{article}

\begin{document}
Lorem ipsum...
\end{document}
```
