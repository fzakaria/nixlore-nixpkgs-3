From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs-unstable blocked by failing inkscape on darwin
Date: Tue, 21 Apr 2020 23:22:50 +0000
Message-ID: <85713.c617462107@nixpkgs.nixlore.dev>
In-Reply-To: <85713@nixpkgs.nixlore.dev>
References: <85713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85713#issuecomment-617462107
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see a .so being explicitly referenced in the nix expression, there's probably something that needs to be patched for darwin to look for the correct shared-library extension.
