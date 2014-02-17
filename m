From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.digestiveFunctors: Do not jailbreak
Date: Mon, 17 Feb 2014 14:23:27 +0000
Message-ID: <1762.c35285587@nixpkgs.nixlore.dev>
In-Reply-To: <1762@nixpkgs.nixlore.dev>
References: <1762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1762#issuecomment-35285587
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are also reasons why one might want this to break with newer versions of dependencies that still compile fine, due to type classes changing semantics.
