From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: provide nss modules globally instead of hacking them with nscd
Date: Thu, 07 May 2020 11:09:41 +0000
Message-ID: <55276.c625188558@nixpkgs.nixlore.dev>
In-Reply-To: <55276@nixpkgs.nixlore.dev>
References: <55276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55276#issuecomment-625188558
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

However; the issue that is being described the the problem of updating _glibc_ in place;  (which we never do; as each glibc version lives in a different nix store path) whilst the issue we're trying to solve here is updating _nss modules_ in place .  This still sounds safe to do to me.

However I do not particularly mind keeping the `nscd` system in place
