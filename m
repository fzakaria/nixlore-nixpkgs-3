From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.7 venv fails to create a venv
Date: Tue, 14 Jan 2020 13:10:17 +0000
Message-ID: <77614.c574166017@nixpkgs.nixlore.dev>
In-Reply-To: <77614@nixpkgs.nixlore.dev>
References: <77614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77614#issuecomment-574166017
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so it's expected behavior that `python -m venv .` fails? the documentation created in #77569 reads like [exactly that call](https://github.com/NixOS/nixpkgs/pull/77569/files#diff-2d4bcf426de71d9a41c07489a5e31275R1084) should still work, and it desn't look like anything special is added to the environment for that.
