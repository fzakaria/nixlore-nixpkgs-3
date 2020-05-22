From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem with deps in build-bazel-package
Date: Fri, 22 May 2020 04:34:56 +0000
Message-ID: <87922.c632474302@nixpkgs.nixlore.dev>
In-Reply-To: <87922@nixpkgs.nixlore.dev>
References: <87922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87922#issuecomment-632474302
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I [overrode](https://github.com/Wulfsta/nixos-rocm/blob/tensorflow-source/pkgs/development/libraries/tensorflow/2/default.nix#L368) `buildphase`, and my suspicions about fetch were correct. This successfully builds `deps`, and I would recommend this change be considered for the next version of Bazel that is packaged.
