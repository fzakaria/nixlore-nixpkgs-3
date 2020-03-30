From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: don't implicitly enable local resolver in resolvconf
Date: Mon, 30 Mar 2020 12:01:34 +0000
Message-ID: <83540.c605957928@nixpkgs.nixlore.dev>
In-Reply-To: <83540@nixpkgs.nixlore.dev>
References: <83540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83540#issuecomment-605957928
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK the DNS server packages that defaults to `networking.resolvconf.useLocalResolver = true` are `unbound`, `bind`, `dnsmasq`. But most do not, like `stubby`, `nsd`, etc. Not sure what the behaviour should be, but it seems inconsistent now.
