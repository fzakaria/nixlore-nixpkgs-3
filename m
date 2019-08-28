From: "alkeryn" <alkeryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Access system level option from profile level overlays
Date: Wed, 28 Aug 2019 18:45:40 +0000
Message-ID: <67636.c525873328@nixpkgs.nixlore.dev>
In-Reply-To: <67636@nixpkgs.nixlore.dev>
References: <67636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67636#issuecomment-525873328
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The package set does not depend on the operating system modules. Packages may define their own options, and modules may offer to expose those options, but it is not (going to be) possible to access module options from the package set.

But that's exactly what i wanna do, not from packages directly (as that would mess with determinism) but from an overlay (read by nix-env and other profile commands)
