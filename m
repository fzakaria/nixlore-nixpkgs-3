From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libinput binaries are non-functional (missing python/evdev?)
Date: Wed, 08 Jul 2020 14:22:35 +0000
Message-ID: <48252.c655551955@nixpkgs.nixlore.dev>
In-Reply-To: <48252@nixpkgs.nixlore.dev>
References: <48252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48252#issuecomment-655551955
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure what you mean by "unpure" fetch of dependencies. Do you want to replace libinput on your system with the fixed one? In this case the tools do not need to be installed so you should be able to run it using `nix-shell` from this branch. But in general, there is `system.replaceRuntimeDependencies` NixOS option.
