From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.labelbox: init at 2.1
Date: Tue, 10 Sep 2019 17:17:34 +0000
Message-ID: <68097.c530035672@nixpkgs.nixlore.dev>
In-Reply-To: <68097@nixpkgs.nixlore.dev>
References: <68097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68097#issuecomment-530035672
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that there were no tests ran, it appears that the pypi package doesn't include tests. I would pull source from https://github.com/Labelbox/labelbox-python so that tests are ran (this will help to know if the package is broken by one of it's dependencies being updated)
