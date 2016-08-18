From: "KibaFox" <KibaFox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.asciinema: init at 1.3.0
Date: Thu, 18 Aug 2016 13:13:06 +0000
Message-ID: <17807.c240718553@nixpkgs.nixlore.dev>
In-Reply-To: <17807@nixpkgs.nixlore.dev>
References: <17807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17807#issuecomment-240718553
X-GitHub-Login: KibaFox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh thank you for taking the time to review my pull request.

I looked into the PyPi package and noticed that it does not include tests, however the [asciinema GitHub project](https://github.com/asciinema/asciinema) does include tests.  I've set `doCheck = false`, but I can also have it fetch the project from GitHub and run tests.  What do you think is the best practice?
