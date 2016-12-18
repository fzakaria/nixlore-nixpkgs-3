From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cjdns: added option addExtraHosts
Date: Sun, 18 Dec 2016 13:13:48 +0000
Message-ID: <21249.c267820507@nixpkgs.nixlore.dev>
In-Reply-To: <21249@nixpkgs.nixlore.dev>
References: <21249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21249#issuecomment-267820507
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To preserve history, I think it'd be better to revert 60ded3f3632d221ca3f82a52392e155517880456 and then add the conditional as a separate commit.
