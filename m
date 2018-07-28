From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: add yarnpkg bin alias output
Date: Sat, 28 Jul 2018 23:37:15 +0000
Message-ID: <44133.c408641641@nixpkgs.nixlore.dev>
In-Reply-To: <44133@nixpkgs.nixlore.dev>
References: <44133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44133#issuecomment-408641641
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am thinking we should just move to using ```nodePackages.yarn``` & get rid of this one altogether. ```nodePackages.yarn``` runs yarn's package.json which sets up this symlink automatically.
