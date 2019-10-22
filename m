From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do I access SELinux Python bindings?
Date: Tue, 22 Oct 2019 11:48:53 +0000
Message-ID: <70980.c544924304@nixpkgs.nixlore.dev>
In-Reply-To: <70980@nixpkgs.nixlore.dev>
References: <70980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70980#issuecomment-544924304
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I should have been more explicit, the override should go to `pkgs/top-level/python-packages.nix`, see https://github.com/NixOS/nixpkgs/pull/71659.
