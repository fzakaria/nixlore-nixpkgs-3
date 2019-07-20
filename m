From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Revert "bazel: drop absolute Python path"
Date: Sat, 20 Jul 2019 07:37:15 +0000
Message-ID: <65137.c513445419@nixpkgs.nixlore.dev>
In-Reply-To: <65137@nixpkgs.nixlore.dev>
References: <65137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65137#issuecomment-513445419
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sad news. We'll also need Python 2 test, and just reverting this commit would break it, so we need to find another way.

Do you use Nix hacks (i.e. do you build with `buildBazelPackage`)? If not, do you have Python in PATH?
