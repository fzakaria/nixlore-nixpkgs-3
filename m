From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] sourcehut/update-4
Date: Mon, 30 Dec 2019 15:38:06 +0000
Message-ID: <76677.c569712922@nixpkgs.nixlore.dev>
In-Reply-To: <76677@nixpkgs.nixlore.dev>
References: <76677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76677#issuecomment-569712922
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

srht should build fine now (probably forgot to cherry-pick the commit), having problems with `python3.7-python-hglib-2.6.1` stalling on `installCheckPhase` now which is unrelated? Otherwise everything else is fine.
