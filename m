From: "zarybnicky" <zarybnicky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipenv: fix python loading issue
Date: Wed, 06 Mar 2019 13:10:51 +0000
Message-ID: <56495.c470101308@nixpkgs.nixlore.dev>
In-Reply-To: <56495@nixpkgs.nixlore.dev>
References: <56495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56495#issuecomment-470101308
X-GitHub-Login: zarybnicky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that this fixes virtualenv creation (e.g. `pipenv --python 3`) and doesn't break virtualenv usage.
