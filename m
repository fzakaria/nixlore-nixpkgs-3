From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow platform compatibility to be queried on packages
Date: Fri, 13 Jan 2017 06:43:32 +0000
Message-ID: <21845.c272373073@nixpkgs.nixlore.dev>
In-Reply-To: <21845@nixpkgs.nixlore.dev>
References: <21845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21845#issuecomment-272373073
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since nix is lazy to begin with, how about a way to express derivation that cannot materialize for a reason,

that way attributes may still be accessible, but one could request that reason and/or simply watch it fail to materialize
