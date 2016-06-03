From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Python-gnutls fixed + various new python libraries
Date: Fri, 03 Jun 2016 15:57:24 +0000
Message-ID: <15949.c223618683@nixpkgs.nixlore.dev>
In-Reply-To: <15949@nixpkgs.nixlore.dev>
References: <15949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15949#issuecomment-223618683
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @FRidh,

I was unsure what the best option would be. The old URL scheme is not available anymore.. I really have no clue how to obtain those old urls for new packages. 

Has there been any decision on whether to choose for the CDN (https://pypi.python.org/mirrors) or continue using actual independent mirrors on different URLs (https://www.pypi-mirrors.org) hosted by different organisations - which seems the most robust to me. Currently there is only one mirror listed: 

  # Python PyPI mirrors
  pypi = [
    https://pypi.io/packages/source/
  ];
