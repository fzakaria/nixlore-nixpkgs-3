From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-update: init at 1.5.2
Date: Sun, 20 May 2018 08:24:12 +0000
Message-ID: <40575.c390465687@nixpkgs.nixlore.dev>
In-Reply-To: <40575@nixpkgs.nixlore.dev>
References: <40575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40575#issuecomment-390465687
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92:
> This is weird changing it from propagatedBuildInputs to buildInputs should not have an effect on the package itself.

Sure, but changing from `propagatedBuiltInputs` to `propagatedBuildInputs` can make a huge difference (`Built` -> `Build`).
