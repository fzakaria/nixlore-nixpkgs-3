From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.22.0 -> 0.24.0
Date: Sat, 30 Mar 2019 07:55:56 +0000
Message-ID: <58147.c478218059@nixpkgs.nixlore.dev>
In-Reply-To: <58147@nixpkgs.nixlore.dev>
References: <58147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58147#issuecomment-478218059
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had completely forgotten about `extra-sandbox-paths`: https://github.com/NixOS/nix/issues/2732#issuecomment-474150868

It's possible the value of that setting on hydra changed recently, but on master `bazel` is ok because it was built from before the change, so it's still cached.

@LnL7 Do you know where I can look up the value of that setting on hydra.nixos.org? I couldn't find anything in https://github.com/NixOS/nixos-org-configurations.
