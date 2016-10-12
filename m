From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simple-scan: 3.21 -> 3.22
Date: Wed, 12 Oct 2016 15:37:06 +0000
Message-ID: <19482.c253249665@nixpkgs.nixlore.dev>
In-Reply-To: <19482@nixpkgs.nixlore.dev>
References: <19482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19482#issuecomment-253249665
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The resulting `simple-scan` consistently refused to open a window on Nix/Ubuntu, spinning busily. Then I ran the identical `nix-env` command line _again_. Now it's fine. Weird.

Anyway: merged. Thanks!
