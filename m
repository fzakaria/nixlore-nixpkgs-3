From: "ysndr" <ysndr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.mermaid-cli: init 8.4.8
Date: Wed, 13 May 2020 21:31:35 +0000
Message-ID: <87766.c628256975@nixpkgs.nixlore.dev>
In-Reply-To: <87766@nixpkgs.nixlore.dev>
References: <87766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87766#issuecomment-628256975
X-GitHub-Login: ysndr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What kind of system are you using? Are you on NixOS or nix on linux?

It's probably related to puppeteer being download during the build phase which is not possible in the sandbox. Maybe this is less strict on MacOS where I used it.
