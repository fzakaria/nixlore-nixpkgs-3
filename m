From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundlerApp: take buildInputs
Date: Fri, 24 Aug 2018 18:03:50 +0000
Message-ID: <45435.c415837002@nixpkgs.nixlore.dev>
In-Reply-To: <45435@nixpkgs.nixlore.dev>
References: <45435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45435#issuecomment-415837002
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin if `makeWrapper` isn't passed, the `scripts` parameter doesn't work. I guess I could add it later if `scripts` is set, rather than having it be a default…
