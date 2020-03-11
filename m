From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pari: 2.11.2 -> 2.11.3
Date: Wed, 11 Mar 2020 10:41:26 +0000
Message-ID: <81950.c597561050@nixpkgs.nixlore.dev>
In-Reply-To: <81950@nixpkgs.nixlore.dev>
References: <81950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81950#issuecomment-597561050
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it was a stupid idea to merge this without being able to test sage. I relied on this being harmless because its just a patch update. It causes breakage though: https://github.com/NixOS/nixpkgs/pull/82311

Likely the solutions are still equivalent and correct, but lets just revert for now until upstream figures it out: https://github.com/NixOS/nixpkgs/pull/82311
