From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Reduce AsciiDoctor closure size
Date: Wed, 04 Mar 2020 16:31:36 +0000
Message-ID: <77149.c594645914@nixpkgs.nixlore.dev>
In-Reply-To: <77149@nixpkgs.nixlore.dev>
References: <77149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77149#issuecomment-594645914
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @zimbatm, It seems this broke stuff, I now get
> ```
> Error: Could not find or load main class org.asciidoctor.diagram.CommandServer
> asciidoctor: ERROR: index.adoc: line 70: Failed to generate image: end of file reached
> ```
> when I use `-r asciidoctor-diagram` and have plantuml diagrams, and
> the error message seems to relate to the removal of the JARs.
>
> Can I get the JARs from somewhere else now?

Are you using JRuby?
