From: "robinp" <robinp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-specific overrides in bazel 0.21 broke java compilation
Date: Mon, 28 Jan 2019 11:14:52 +0000
Message-ID: <54289.c458090008@nixpkgs.nixlore.dev>
In-Reply-To: <54289@nixpkgs.nixlore.dev>
References: <54289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54289#issuecomment-458090008
X-GitHub-Login: robinp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good.

The four arguments are not that orthogonal. As I understand, `*java_toolchain` provides the configuration for `*javabase`, latter being just the binary. Then host and target mode work as described in https://docs.bazel.build/versions/master/skylark/rules.html#configurations.
