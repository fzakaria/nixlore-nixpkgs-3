From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document usage and purpose of (propagated)nativeBuildInputs in nixpkgs manual
Date: Thu, 06 Jul 2017 18:27:42 +0000
Message-ID: <1915.c313480175@nixpkgs.nixlore.dev>
In-Reply-To: <1915@nixpkgs.nixlore.dev>
References: <1915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1915#issuecomment-313480175
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no way to specify a default role. That would be nice though. You could hack something one-off in `pkgs/top-level/splice.nix`, though.
