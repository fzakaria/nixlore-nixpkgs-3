From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iptables: 1.6.2 -> 1.8.0
Date: Fri, 16 Nov 2018 18:07:12 +0000
Message-ID: <47780.c439477877@nixpkgs.nixlore.dev>
In-Reply-To: <47780@nixpkgs.nixlore.dev>
References: <47780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47780#issuecomment-439477877
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please bump to 1.8.2; two patches of interest are used here (pick or otherwise use as you like):

* https://github.com/dtzWill/nixpkgs/commit/0be9b98815627e4d52af088eb9d3389de9fa8687
* https://github.com/dtzWill/nixpkgs/commit/aefa8bb7856a3f8637c4ae3a08a0883264d70e8b

Patches were added locally because I wasn't sure how "stable" they'd be from upstream git repo web interface (example: http://git.netfilter.org/iptables/commit/?id=907e429d7548157016cd51aba4adc5d0c7d9f816 ).
