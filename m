From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: Multi-package development environments
Date: Mon, 25 Jun 2018 02:56:36 +0000
Message-ID: <10902.c399816809@nixpkgs.nixlore.dev>
In-Reply-To: <10902@nixpkgs.nixlore.dev>
References: <10902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10902#issuecomment-399816809
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@elvishjerricco's `shellFor` has perfectly solved the common case where the packages under development immediately, rather than transitively, depend on each other.
