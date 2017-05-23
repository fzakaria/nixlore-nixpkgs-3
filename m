From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] kubernetes: 1.5.6 -> 1.7.1
Date: Tue, 23 May 2017 09:17:21 +0000
Message-ID: <25426.c303340333@nixpkgs.nixlore.dev>
In-Reply-To: <25426@nixpkgs.nixlore.dev>
References: <25426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25426#issuecomment-303340333
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have upgraded kubernetes to 1.6.4, and added DNS test, because when I upgraded my personal cluster and enabled kubernetes.dns.enable option, the containers had no access to dns server on host, I also fixed that with extra iptables rule. Everything else went smooth during upgrade procedure.
