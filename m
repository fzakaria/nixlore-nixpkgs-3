From: "snicket2100" <snicket2100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnscrypt-proxy2: service restart on failure
Date: Wed, 06 May 2020 22:05:38 +0000
Message-ID: <87145.c624915869@nixpkgs.nixlore.dev>
In-Reply-To: <87145@nixpkgs.nixlore.dev>
References: <87145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87145#issuecomment-624915869
X-GitHub-Login: snicket2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't sure whether to use `on-failure` / `on-abnormal`/ `on-abort` instead of `always`. Would be happy to hear what the NixOS conventions are in this area.
