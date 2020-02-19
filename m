From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-remote: 2020-01-29 -> 1.0.0
Date: Wed, 19 Feb 2020 22:06:46 +0000
Message-ID: <80527.c588496357@nixpkgs.nixlore.dev>
In-Reply-To: <80527@nixpkgs.nixlore.dev>
References: <80527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80527#issuecomment-588496357
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change looks good, but it doesn't build on darwin because bazel has been failing for a while now: https://hydra.nixos.org/job/nixpkgs/trunk/bazel.x86_64-darwin
