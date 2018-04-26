From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux bootstrap: remove assertion failure from dev, fixes 'nix eval'
Date: Thu, 26 Apr 2018 15:36:28 +0000
Message-ID: <39562.r115631840@nixpkgs.nixlore.dev>
In-Reply-To: <39562@nixpkgs.nixlore.dev>
References: <39562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39562#pullrequestreview-115631840
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yay! Now `stdenv.glibc` is used elsewhere and I forget where it comes from, but that should go anyways. Definitely want to ofborg this, but then let it rip!

Reviewed-by: Ericson2314 <Ericson2314@users.noreply.github.com>
