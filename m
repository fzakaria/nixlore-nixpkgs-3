From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prefix for node packages
Date: Tue, 07 Jan 2014 20:17:39 +0000
Message-ID: <1471.c31775018@nixpkgs.nixlore.dev>
In-Reply-To: <1471@nixpkgs.nixlore.dev>
References: <1471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1471#issuecomment-31775018
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure whether having binaries is enough to count as an "application". nose for example is a python test tool and setuptools ships with easy_install and a couple more binaries. Both I would like to see as python2.7-nose and python2.7-setuptools, not without a prefix. Whereas offlineimap and afew, two tools concerned with handling emails, I would like to see without prefix.
