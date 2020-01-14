From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: make darwin builds reproducable
Date: Tue, 14 Jan 2020 11:06:08 +0000
Message-ID: <77632.c574122615@nixpkgs.nixlore.dev>
In-Reply-To: <77632@nixpkgs.nixlore.dev>
References: <77632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77632#issuecomment-574122615
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, but it's explicitly disabled for some reason.

@matthewbauer Why did you disabled the deployment target for cmake 8beb809fd1da? We _do_ want binaries to have a minimum version.
