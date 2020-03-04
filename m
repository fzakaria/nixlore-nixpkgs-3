From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Reduce AsciiDoctor closure size
Date: Wed, 04 Mar 2020 16:34:02 +0000
Message-ID: <77149.c594647161@nixpkgs.nixlore.dev>
In-Reply-To: <77149@nixpkgs.nixlore.dev>
References: <77149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77149#issuecomment-594647161
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think so, just calling `asciidoctor` in the `buildPhase` of a derivation, and it broke compared to the 19.09 release branch. Let me try to reproduce in isolation.
