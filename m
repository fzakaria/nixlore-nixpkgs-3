From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add gsutil package.
Date: Tue, 30 Sep 2014 22:12:56 +0000
Message-ID: <4337.c57391432@nixpkgs.nixlore.dev>
In-Reply-To: <4337@nixpkgs.nixlore.dev>
References: <4337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4337#issuecomment-57391432
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not just use `buildPythonPackage` function and install it from https://pypi.python.org/pypi/gsutil?
