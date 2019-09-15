From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nut: fix build with openssl 1.1
Date: Sun, 15 Sep 2019 05:17:02 +0000
Message-ID: <67906.c531535542@nixpkgs.nixlore.dev>
In-Reply-To: <67906@nixpkgs.nixlore.dev>
References: <67906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67906#issuecomment-531535542
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oops, it appears i was too slow and @aanderse took it upon themself to fix it by using `nss` instead of `openssl`. which approach do we want to take?
