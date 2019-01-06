From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dockerfile-parse: init at 0.0.13
Date: Sun, 06 Jan 2019 10:30:13 +0000
Message-ID: <53422.c451731053@nixpkgs.nixlore.dev>
In-Reply-To: <53422@nixpkgs.nixlore.dev>
References: <53422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53422#issuecomment-451731053
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh: is there a difference how the propagatedBuildInputs between Python2 and Python3 are handled? Because this build just fine with Python 2.7, and with the previous incarnations I had (that included pythonPackages, which you recommended not to use) in Python3.7 everything also worked just as well? So behaviour seems inconsistent ...
