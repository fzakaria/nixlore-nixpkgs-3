From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] buildPythonPackage: use wheels internally
Date: Thu, 19 Nov 2015 11:13:07 +0000
Message-ID: <11086.c158025661@nixpkgs.nixlore.dev>
In-Reply-To: <11086@nixpkgs.nixlore.dev>
References: <11086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11086#issuecomment-158025661
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are [around 200 failures](https://headcounter.org/hydra/jobset/iElectric/python-wip#tabs-evaluations), mostly numpy (which I'll try to fix asap). I consider this ready for review now. I'll be collecting reviews until 26th November and then merge this refactoring if no obstacles are in the way.
