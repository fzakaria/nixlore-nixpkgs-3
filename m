From: "wd15" <wd15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sfepy: init at 2019.2
Date: Sat, 07 Sep 2019 02:44:43 +0000
Message-ID: <67788.c529065049@nixpkgs.nixlore.dev>
In-Reply-To: <67788@nixpkgs.nixlore.dev>
References: <67788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67788#issuecomment-529065049
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I filed [an issue](https://github.com/sfepy/sfepy/issues/552) with the Sfepy developer regarding having a `--fast` option for the tests, but in the meantime I removed the slowest ones so we can move forward with this. The tests run in ~20s now for me.
