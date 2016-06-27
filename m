From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] errbot: init at 4.2.2
Date: Mon, 27 Jun 2016 13:17:46 +0000
Message-ID: <16551.c228742394@nixpkgs.nixlore.dev>
In-Reply-To: <16551@nixpkgs.nixlore.dev>
References: <16551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16551#issuecomment-228742394
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a strong opinion which way to go, but adding `disabled = pythonPackages.isPy27` or `disabled = !pythonPackages.isPy3k` (depending whether pypy works) would be an option :wink:

But since both ways are currently used in nixpkgs it's most probably fine either way.
