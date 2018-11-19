From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-mnist: init at 0.6
Date: Mon, 19 Nov 2018 01:18:25 +0000
Message-ID: <50655.c439744675@nixpkgs.nixlore.dev>
In-Reply-To: <50655@nixpkgs.nixlore.dev>
References: <50655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50655#issuecomment-439744675
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To run the tests of this package, we need this other package: https://github.com/NixOS/nixpkgs/pull/50448 to be first merged. This is because the tests rely on the dataset: https://github.com/sorki/python-mnist/blob/master/test.sh
