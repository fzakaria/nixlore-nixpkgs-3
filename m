From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to use impureEnvVars
Date: Fri, 01 Sep 2017 11:46:09 +0000
Message-ID: <28816.c326560243@nixpkgs.nixlore.dev>
In-Reply-To: <28816@nixpkgs.nixlore.dev>
References: <28816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28816#issuecomment-326560243
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another element is that I successfully used `fetch_url` in the same http proxy environment. So, the propagation of this variable works well with in the `fetch_url` expression but not in my `buildPhase`.
