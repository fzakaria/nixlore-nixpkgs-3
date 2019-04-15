From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyschedule: init at 0.2.34
Date: Mon, 15 Apr 2019 03:06:42 +0000
Message-ID: <59541.c483092596@nixpkgs.nixlore.dev>
In-Reply-To: <59541@nixpkgs.nixlore.dev>
References: <59541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59541#issuecomment-483092596
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On that note. Yes I've run into this many times. I'll have to have a message that I can paste as an issue for the project when I run into this.

Exactly, pretty much an explanation we can all agree on.
This looks paste-able from dotlambda

* https://github.com/clarete/forbiddenfruit/pull/23

Web search for reference
* https://duckduckgo.com/?q=dotlambda+site%3Agithub.com+Include+tests+in+PyPi+tarball&t=h_&ia=web

I also like to mention that Debian requires using the source tarball, and prefers having tests to verify the package was installed successfully. Gentoo also has dedicated test phase for this as well.
