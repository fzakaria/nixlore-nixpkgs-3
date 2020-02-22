From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] breezy: init at 3.0.2
Date: Sat, 22 Feb 2020 18:21:03 +0000
Message-ID: <80808.r363043086@nixpkgs.nixlore.dev>
In-Reply-To: <80808@nixpkgs.nixlore.dev>
References: <80808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80808#pullrequestreview-363043086
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the lazr packages are PEP420 compliant, but it might be useful to do a `pythonImportsCheck = [ "lazr.package" ];` just to ensure that a package isn't exporting a rogue `__init__.py`
