From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OSMPythonTools: init at 0.2.6
Date: Tue, 18 Feb 2020 18:14:12 +0000
Message-ID: <80444.c587599907@nixpkgs.nixlore.dev>
In-Reply-To: <80444@nixpkgs.nixlore.dev>
References: <80444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80444#issuecomment-587599907
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've renamed the patch file, as I've noticed that [PyPI package `DateTime`](https://pypi.org/project/DateTime/) doesn't even shadow Python's built-in `datetime` module (due to different casing of the module names), so that that dependency isn't even used. Reported upstream as mocnik-science/osm-python-tools#16
