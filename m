From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] pythonPackages.pysmt: init at 0.8.0
Date: Tue, 10 Sep 2019 18:37:38 +0000
Message-ID: <68422.c530066361@nixpkgs.nixlore.dev>
In-Reply-To: <68422@nixpkgs.nixlore.dev>
References: <68422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68422#issuecomment-530066361
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mmmh, don't know where the comment about slow tests came from...
There just seem to be broken using PyPI: pysmt/pysmt#608 .

Hence, I fetch the package from GitHub, and the tests run fine.
