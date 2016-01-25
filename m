From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: tests that create temporary directories fail with PermissionError
Date: Mon, 25 Jan 2016 14:43:28 +0000
Message-ID: <12591.c174527118@nixpkgs.nixlore.dev>
In-Reply-To: <12591@nixpkgs.nixlore.dev>
References: <12591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12591#issuecomment-174527118
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh some of python packages point `$HOME` to `$TMPDIR` or similar
