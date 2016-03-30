From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make virtualenv use pythonFull, not python
Date: Wed, 30 Mar 2016 18:12:12 +0000
Message-ID: <7134.c203560994@nixpkgs.nixlore.dev>
In-Reply-To: <7134@nixpkgs.nixlore.dev>
References: <7134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7134#issuecomment-203560994
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is mostly about UX. `python` doesn't have readline or sqlite3, which is very annoying in virtualenv. I've been thinking we'd just include both by default since they're light and convenient.
