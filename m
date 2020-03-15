From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Next-Browser fails to start with a valid D-BUS address set
Date: Sun, 15 Mar 2020 19:14:53 +0000
Message-ID: <82631.c599252032@nixpkgs.nixlore.dev>
In-Reply-To: <82631@nixpkgs.nixlore.dev>
References: <82631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82631#issuecomment-599252032
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This](https://github.com/vindarel/cl-str/commit/d020eb909dae95f223a3be9a407a167c2d0705d4) is the interface breaking commit. It seems our version of `str` is a [few days too old](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/lisp-modules/quicklisp-to-nix-output/str.nix)
