From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SANE: BJNP discovery is blocked by default firewall rules
Date: Fri, 09 Jun 2023 16:04:06 +0000
Message-ID: <28406.c1584818363@nixpkgs.nixlore.dev>
In-Reply-To: <28406@nixpkgs.nixlore.dev>
References: <28406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28406#issuecomment-1584818363
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this issue can be closed, since:
- [0cf8b1c](https://github.com/NixOS/nixpkgs/commit/0cf8b1c078e5564ee3a6abf5b07e656c424f0ea1) added the required `openFirewall` option
- `sane-airscan` offers an alternative

Feel free to re-open if you believe there's still a problem and add some details about your setup/problem.
