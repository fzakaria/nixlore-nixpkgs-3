From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash-completion 2.9 breaks packages installing custom completions
Date: Tue, 22 Oct 2019 12:43:37 +0000
Message-ID: <71662.c544943659@nixpkgs.nixlore.dev>
In-Reply-To: <71662@nixpkgs.nixlore.dev>
References: <71662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71662#issuecomment-544943659
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that might work too. Or reverting https://github.com/scop/bash-completion/commit/81ba2c7e7dfbaefbafa1e8615727c9612e5fb314.
