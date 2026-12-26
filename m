From: "wrbbz" <wrbbz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] n8n: 2.39.6 -> 2.50.20
Date: Sat, 26 Dec 2026 09:13:44 +0000
Message-ID: <607452.c8089462502@nixpkgs.nixlore.dev>
In-Reply-To: <607452@nixpkgs.nixlore.dev>
References: <607452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607452#issuecomment-8089462502
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, we can accept failing of n8n on darwin system. `nix build .#n8n.tests` succeeded on x86_64-linux. But I am not sure that it is a good solution
