From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.atom: init at 0.4.1
Date: Wed, 10 Oct 2018 01:07:01 +0000
Message-ID: <48133.c428403363@nixpkgs.nixlore.dev>
In-Reply-To: <48133@nixpkgs.nixlore.dev>
References: <48133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48133#issuecomment-428403363
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent a long while trying to figure out how to get it to run the tests; it seems to still be running them but not find anything?  

Seems upstream is using `py.test`, but they also have a `Makefile` deployed, which I think is why the build function is getting confused?
https://github.com/nucleic/atom/blob/master/.travis.yml#L31
