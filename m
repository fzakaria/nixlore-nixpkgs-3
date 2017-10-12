From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypcap: init at 1.1.6
Date: Thu, 12 Oct 2017 15:22:43 +0000
Message-ID: <30226.c336171692@nixpkgs.nixlore.dev>
In-Reply-To: <30226@nixpkgs.nixlore.dev>
References: <30226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30226#issuecomment-336171692
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh The tests should succeed. Before adding the `dpkt`-packages the tests failed and this dependency is just required for the `testsniff.py`-file.
The project just works with Python 2.7 atm as one can read in pynetwork/pypcap/issues/24. That's why I disabled Python 3 in line 7.
I'm using this package in a local repository for over a week and it works fine for me. Otherwise I hand't contributed it…
