From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-unifi: init at 1.2.5
Date: Tue, 27 Sep 2016 09:10:04 +0000
Message-ID: <19001.c249809618@nixpkgs.nixlore.dev>
In-Reply-To: <19001@nixpkgs.nixlore.dev>
References: <19001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19001#issuecomment-249809618
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The packages build, but tests aren't run. 

> Ran 0 tests in 0.000s

Either this means test invokation is incorrect, or there simply aren't any tests in which case `doCheck = false;` should be set.
