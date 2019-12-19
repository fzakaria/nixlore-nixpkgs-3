From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtbase: python2 -> python3
Date: Thu, 19 Dec 2019 03:17:03 +0000
Message-ID: <75916.c567312876@nixpkgs.nixlore.dev>
In-Reply-To: <75916@nixpkgs.nixlore.dev>
References: <75916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75916#issuecomment-567312876
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in python3, `import __future__` essentially does nothing. You should only need the python3 interpreter if that's the case

EDIT: what i said isn't technically true, but the most common use case it to allow for python2 to run python3 code.
