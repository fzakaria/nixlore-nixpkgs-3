From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: reptyr: build hangs on master
Date: Fri, 06 Dec 2019 03:31:35 +0000
Message-ID: <75076.c562417908@nixpkgs.nixlore.dev>
In-Reply-To: <75076@nixpkgs.nixlore.dev>
References: <75076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75076#issuecomment-562417908
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed in reptyr master, bisected to: https://github.com/nelhage/reptyr/commit/bca3070ac0f3888b5d37ee162505be81b3b496ff
