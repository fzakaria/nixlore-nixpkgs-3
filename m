From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parsedatetime: 1.4 -> 1.5
Date: Mon, 09 May 2016 10:01:04 +0000
Message-ID: <15318.c217824381@nixpkgs.nixlore.dev>
In-Reply-To: <15318@nixpkgs.nixlore.dev>
References: <15318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15318#issuecomment-217824381
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @vrthra . In the future, please add it's a Python package to the commit name, e.g. by writing `pythonPackages.parsedatetime`.

Furthermore, could you test whether dependents still build. It seems letsencrypt depends on it. Relevant for @fpletz perhaps?
