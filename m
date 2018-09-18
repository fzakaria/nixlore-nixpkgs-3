From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arelle: fix build, use current python3
Date: Tue, 18 Sep 2018 21:06:27 +0000
Message-ID: <46862.c422554902@nixpkgs.nixlore.dev>
In-Reply-To: <46862@nixpkgs.nixlore.dev>
References: <46862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46862#issuecomment-422554902
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. I cannot reproduce the failure on x86_64-linux.
Builds fine on my system but runs 0 tests. And yes, the derivation hash is the same.
