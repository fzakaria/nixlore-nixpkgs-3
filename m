From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ld-wrapper: Use .dylib not .so on Darwin
Date: Tue, 30 Mar 2021 21:05:19 +0000
Message-ID: <29317.c810577218@nixpkgs.nixlore.dev>
In-Reply-To: <29317@nixpkgs.nixlore.dev>
References: <29317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29317#issuecomment-810577218
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well there seem to be both .so and .dylib on darwin depending on the package bothering to be conditional. Someone from @NixOS/darwin-maintainers should say whether whatever functionality ld-wrapper was doing here is useful for non-ELF, and if so I'll revive it else I'll just close it.
