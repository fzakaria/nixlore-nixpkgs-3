From: "uskudnik" <uskudnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.aioprocessing: init at 1.0.1
Date: Fri, 26 Oct 2018 19:23:25 +0000
Message-ID: <49170.c433517002@nixpkgs.nixlore.dev>
In-Reply-To: <49170@nixpkgs.nixlore.dev>
References: <49170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49170#issuecomment-433517002
X-GitHub-Login: uskudnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien I did, tests are [excluded](https://github.com/dano/aioprocessing/blob/9ec42dd08bcc2923699392508f53020d8c6ac71c/setup.py#L10) from the package so no tests are run:

````
Ran 0 tests in 0.000s

OK
````
