From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add `types.secretPath`
Date: Tue, 28 Jan 2020 02:57:12 +0000
Message-ID: <78640.c579056484@nixpkgs.nixlore.dev>
In-Reply-To: <78640@nixpkgs.nixlore.dev>
References: <78640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78640#issuecomment-579056484
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this prevents me from shooting myself in the foot with `services.foo.passwordFile = pkgs.writeText "bad-idea.txt" "notSoSecret";`?
