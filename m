From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darkcoin 0.10.99.99 -> Dash 0.12.0.55
Date: Tue, 10 Nov 2015 08:36:03 +0000
Message-ID: <10772.c155358140@nixpkgs.nixlore.dev>
In-Reply-To: <10772@nixpkgs.nixlore.dev>
References: <10772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10772#issuecomment-155358140
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you say something about changng the binary names? Or the package name - to something as "altcoins.dashpay"?
As I list the directory, this is the result:

$ ls fakeroot/nixpkgs/outputs/altcoins.dash/bin                                                                                     ~
dash-cli  dashd  dash-qt  dash-tx  test_dash  test_dash-qt

No clashing with "dash" shell.
