From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.awkward1: init at 0.1.28
Date: Mon, 11 Nov 2019 21:46:27 +0000
Message-ID: <73212.c552630991@nixpkgs.nixlore.dev>
In-Reply-To: <73212@nixpkgs.nixlore.dev>
References: <73212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73212#issuecomment-552630991
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do you mind having the directories in python-modules be named awkward0 and awkward1

I don't see a reason to do that. In general, we do this directory structure for most simple multi-version packages. The awkward{0,1} business is just a quirk due to limitations of python, it will be eventually gone.
