From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2: 2.0.1 -> 2.1.0
Date: Tue, 12 Dec 2017 14:00:08 +0000
Message-ID: <32346.c351059208@nixpkgs.nixlore.dev>
In-Reply-To: <32346@nixpkgs.nixlore.dev>
References: <32346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32346#issuecomment-351059208
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

why were the `r2-docker` and `r2-indent` binaries dropped?
... ah i see `Only symlink them because require access to the source directory.`
