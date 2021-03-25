From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zswap: loading modules to late
Date: Thu, 25 Mar 2021 19:12:33 +0000
Message-ID: <44901.c807309028@nixpkgs.nixlore.dev>
In-Reply-To: <44901@nixpkgs.nixlore.dev>
References: <44901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44901#issuecomment-807309028
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `systemd-swap` isn't a good choice anymore: https://github.com/Nefelim4ag/systemd-swap/commit/e36ed095bd90d9cdf7931cf7638d5c289fda3cc4
