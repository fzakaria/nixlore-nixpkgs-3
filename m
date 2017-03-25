From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: asciidoctor-pdf not accessible
Date: Sat, 25 Mar 2017 16:19:40 +0000
Message-ID: <24293.c289221972@nixpkgs.nixlore.dev>
In-Reply-To: <24293@nixpkgs.nixlore.dev>
References: <24293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24293#issuecomment-289221972
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably a change in behavior of asciidoctor, which has been upgraded, where the extension has to be loaded explicitly now. Either use `asciidoctor -r asciidoctor-pdf -b pdf` or `asciidoctor-pdf` instead.
