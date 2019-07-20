From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Revert "bazel: drop absolute Python path"
Date: Sat, 20 Jul 2019 18:15:47 +0000
Message-ID: <65137.c513488505@nixpkgs.nixlore.dev>
In-Reply-To: <65137@nixpkgs.nixlore.dev>
References: <65137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65137#issuecomment-513488505
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabling the nix hacks makes it possible to use Bazel without reverting #64903. I'm wondering if we should enable the hacks by default.

```(bazel.override { enableNixHacks = true; })```
