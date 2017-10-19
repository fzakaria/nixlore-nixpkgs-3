From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: man cmake/man ctest don't work
Date: Thu, 19 Oct 2017 07:36:56 +0000
Message-ID: <30561.c337824776@nixpkgs.nixlore.dev>
In-Reply-To: <30561@nixpkgs.nixlore.dev>
References: <30561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30561#issuecomment-337824776
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #24717

Edit: Never mind it is a single output derivation, just missing [`--sphinx-man` configureFlag](https://gitlab.kitware.com/cmake/cmake/blob/c412f40b5ac35ea7ca95ad45cc90d088e09fcb11/bootstrap#L575).
