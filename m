From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchapt: fetching Debian-compatible packages
Date: Thu, 03 Nov 2016 08:55:39 +0000
Message-ID: <20072.c258089934@nixpkgs.nixlore.dev>
In-Reply-To: <20072@nixpkgs.nixlore.dev>
References: <20072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20072#issuecomment-258089934
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it would be nice if this was able to pin versions and/or generate a nix/json file with the current version metadata instead

my personal ideal case would be a regular build job that walks all apt packages regular, bumps versions if possible and _tests_ the result before making a pr

im not a fan of pseudo-determinism that depends on the current time at at all, because in the grand scheme of things its not
