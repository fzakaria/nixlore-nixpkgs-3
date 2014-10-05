From: "m-a-t" <m-a-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra serves GHC 7.8.x binaries for Darwin that contain a broken Haddock executable
Date: Sun, 05 Oct 2014 20:06:07 +0000
Message-ID: <2689.c57950186@nixpkgs.nixlore.dev>
In-Reply-To: <2689@nixpkgs.nixlore.dev>
References: <2689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2689#issuecomment-57950186
X-GitHub-Login: m-a-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, the picture is not clear to me yet. If inotify is a linux-only feature, why is the package available for darwin? As the error comes up only with deactivated binary caches, there must be a binary that was successfully built. Therefore, the build-function is not pure (successful at binary cache producer, failure for me).
For the moment I give up. I guess it is not easy to make a pure nix platform on darwin. But it should be easy to give more help to to end-user if an error occurs. For example: "Create a ticket at xyz." Or: "Sorry, it turned out this package doesn't work on your platform."
