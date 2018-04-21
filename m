From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pijul: 0.8.0 -> 0.10.0
Date: Sat, 21 Apr 2018 21:51:19 +0000
Message-ID: <39313.c383334231@nixpkgs.nixlore.dev>
In-Reply-To: <39313@nixpkgs.nixlore.dev>
References: <39313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39313#issuecomment-383334231
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Won't the dependency hash change every time some dependency has a newer version? Because a Cargo.toml file doesn't specify exact dependencies.
