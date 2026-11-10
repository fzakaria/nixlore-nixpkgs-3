From: "rohan879" <rohan879@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orca-ide: init at 1.4.326
Date: Tue, 10 Nov 2026 05:25:44 +0000
Message-ID: <585502.c6759792467@nixpkgs.nixlore.dev>
In-Reply-To: <585502@nixpkgs.nixlore.dev>
References: <585502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585502#issuecomment-6759792467
X-GitHub-Login: rohan879
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261110052544.cNvo5PdlI-FkU0hJZNobymcfrVk1DCnkuYS-fLLPVC0@z>

I switched it to nixpkgs' electron_43. Orca finds its resources through the path of the Electron binary, so the package uses a renamed copy of electron_43.dist instead of a wrapper. The PR body has the details.
