From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc python: advise against withPackages
Date: Sat, 01 Apr 2017 18:27:24 +0000
Message-ID: <24537.c290938215@nixpkgs.nixlore.dev>
In-Reply-To: <24537@nixpkgs.nixlore.dev>
References: <24537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24537#issuecomment-290938215
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the collisions do not occur with Python 3.x because of [PEP 420](https://www.python.org/dev/peps/pep-0420/).

@bennofs 
Just ignoring the collisions is an easy solution but at the same time also increasing the risk of other serious collisions. Therefore I am not in favor of changing the default.
