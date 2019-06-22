From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bazel: 0.24.0 -> 0.26.0
Date: Sat, 22 Jun 2019 08:34:34 +0000
Message-ID: <62336.c504644267@nixpkgs.nixlore.dev>
In-Reply-To: <62336@nixpkgs.nixlore.dev>
References: <62336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62336#issuecomment-504644267
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting idea! I feel like there is a bit of a "just because you can doesn't mean that you should" going on here, but here we go: https://github.com/NixOS/nixpkgs/pull/63645

I have created a separate attribute for the derivation instead of a list, because a list wouldn't get built with `nix-build -A bazel.test`.
