From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.10.0 -> 2.10.1
Date: Wed, 05 Oct 2016 11:45:38 +0000
Message-ID: <19248.c251652178@nixpkgs.nixlore.dev>
In-Reply-To: <19248@nixpkgs.nixlore.dev>
References: <19248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19248#issuecomment-251652178
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mass-rebuild label is intended for `stdenv` changes. `git` is a fundamental package, no doubt, but it's nowhere near as expensive as a change to, say, `gcc`.
