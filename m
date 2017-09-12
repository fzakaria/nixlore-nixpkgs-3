From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tensorflow 1.1 -> 1.3
Date: Tue, 12 Sep 2017 17:27:22 +0000
Message-ID: <29229.c328924775@nixpkgs.nixlore.dev>
In-Reply-To: <29229@nixpkgs.nixlore.dev>
References: <29229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29229#issuecomment-328924775
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jyp If you're speaking about werkzeug, then there're good news :) Recently I added python3.6 support to tensorflow expression, it got merged  6abb29f460303427d693cb435b2c686477a0865d. cffi works normally on 3.6  so now tensorflow-1.1 is buildable again. Maybe it's better to rebase your work against that commit?
