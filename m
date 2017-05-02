From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: setuptools can fetch from PyPI
Date: Tue, 02 May 2017 08:18:07 +0000
Message-ID: <25428.c298548358@nixpkgs.nixlore.dev>
In-Reply-To: <25428@nixpkgs.nixlore.dev>
References: <25428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25428#issuecomment-298548358
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not everybody uses the sandbox and building without it will work even when you have missing dependencies (see the dogpile.cache pr). This isn't a reason not to use the sandbox, just extra protection to prevent implicit dependencies that won't build on hydra.
