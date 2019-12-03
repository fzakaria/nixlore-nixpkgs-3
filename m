From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symbiyosys: add smt solver backends as optional deps
Date: Tue, 03 Dec 2019 21:29:58 +0000
Message-ID: <71402.c561365597@nixpkgs.nixlore.dev>
In-Reply-To: <71402@nixpkgs.nixlore.dev>
References: <71402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71402#issuecomment-561365597
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thoughtpolice I've adjusted the commit to reflect your suggestions. I completely agree with your reasoning. Also, thanks for the suggestion to use an outer derivation. I'd previously been using an overlay, but I like your solution better.
