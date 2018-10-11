From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.filterpy: init at 1.4.5
Date: Thu, 11 Oct 2018 20:31:08 +0000
Message-ID: <48192.c429107732@nixpkgs.nixlore.dev>
In-Reply-To: <48192@nixpkgs.nixlore.dev>
References: <48192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48192#issuecomment-429107732
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh actually, this seems to even be the only test: https://github.com/rlabbe/filterpy/tree/master/filterpy/common/tests

So you might as well just do `doCheck = false`
